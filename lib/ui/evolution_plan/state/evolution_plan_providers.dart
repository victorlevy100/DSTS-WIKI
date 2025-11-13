import 'dart:collection';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_evolutions_dao.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/repository/digimon_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef EvolutionFetcherAsync = Future<List<EvolutionWithTarget>> Function(int digimonId);

class ChildrenCacheNotifier extends Notifier<Map<int, List<EvolutionWithTarget>>> {
  @override
  Map<int, List<EvolutionWithTarget>> build() => {};

  Future<void> fetch(int id, EvolutionFetcherAsync fetcher) async {
    try {
      final children = await fetcher(id);
      state = {...state, id: children};
    } catch (e) {
      // swallow errors; mantém cache atual
    }
  }

  void setCache(int id, List<EvolutionWithTarget> children) {
    state = {...state, id: children};
  }

  void clear() => state = {};
}

final childrenCacheProvider = NotifierProvider<ChildrenCacheNotifier, Map<int, List<EvolutionWithTarget>>>(ChildrenCacheNotifier.new);

final detailsEvolutionsDaoProvider = Provider<DetailsEvolutionsDao>(
  (ref) => DetailsEvolutionsDao(ref.read(databaseProvider)),
);

final evolutionFetcherProvider = Provider<EvolutionFetcherAsync>((ref) {
  final dao = ref.read(detailsEvolutionsDaoProvider);
  return dao.getEvolutionsWithTarget;
});

class EvolutionGraphData {
  final int rootId;
  final Map<int, List<EvolutionWithTarget>> children;
  final Set<String> cycleEdges;
  final Map<int, String> names;
  final Map<int, String?> images;
  final Map<int, int> depthById;
  final Map<int, int?> parentById;

  EvolutionGraphData._(
    this.rootId,
    this.children,
    this.cycleEdges,
    this.names,
    this.images,
    this.depthById,
    this.parentById,
  );

  factory EvolutionGraphData({
    required int rootId,
    required Map<int, List<EvolutionWithTarget>> children,
    required Set<String> cycleEdges,
    required Map<int, String> names,
    required Map<int, String?> images,
    required Map<int, int> depthById,
    required Map<int, int?> parentById,
  }) {
    final Map<int, List<EvolutionWithTarget>> immutableChildrenMap =
        children.map((k, v) => MapEntry(k, List<EvolutionWithTarget>.unmodifiable(v)));
    return EvolutionGraphData._(
      rootId,
      UnmodifiableMapView<int, List<EvolutionWithTarget>>(immutableChildrenMap),
      UnmodifiableSetView(cycleEdges),
      UnmodifiableMapView(names),
      UnmodifiableMapView(images),
      UnmodifiableMapView(depthById),
      UnmodifiableMapView(parentById),
    );
  }

  bool isRoot(int id) => id == rootId;
  int depthOf(int id) => depthById[id] ?? -1;
  Iterable<int> directChildrenIds(int id) =>
      children[id]?.map((e) => e.evolution.targetId) ?? const Iterable<int>.empty();
  Iterable<int> grandChildrenIds(int id) => directChildrenIds(id)
      .expand((c) => directChildrenIds(c))
      .toSet();
  Iterable<int> idsAtDepth(int depth) => depthById.entries
      .where((e) => e.value == depth)
      .map((e) => e.key);
  Iterable<int> descendantsAtRelativeDepth(int fromId, int relativeDepth) {
    final fromDepth = depthOf(fromId);
    if (fromDepth < 0) return const Iterable<int>.empty();
    final targetDepth = fromDepth + relativeDepth;
    return depthById.entries.where((e) {
      if (e.value != targetDepth) return false;
      int? cur = e.key;
      while (cur != null && cur != fromId) {
        cur = parentById[cur];
      }
      return cur == fromId;
    }).map((e) => e.key);
  }
}

final evolutionGraphProvider = AsyncNotifierProvider.family<
  EvolutionGraphNotifier,
  EvolutionGraphData,
  int
>(EvolutionGraphNotifier.from);

class EvolutionGraphNotifier extends AsyncNotifier<EvolutionGraphData> {
  EvolutionGraphNotifier();
  EvolutionGraphNotifier.from(this.arg);
  late final int arg;

  @override
  Future<EvolutionGraphData> build() async {
    final rootId = arg;
    final repo = ref.read(digimonRepositoryProvider);
    final fetcher = ref.read(evolutionFetcherProvider);
    final children = <int, List<EvolutionWithTarget>>{};
    final cycleEdges = <String>{};
    final names = <int, String>{};
    final images = <int, String?>{};
    final depthById = <int, int>{};
    final parentById = <int, int?>{};
    final root = await repo.getDigimonById(rootId);
    if (root != null) {
      names[root.id] = root.name;
      images[root.id] = root.imageUrl;
    }
    final visited = <int>{};
    final stack = <int>{};
    Future<void> dfs(int id, int depth) async {
      if (stack.contains(id)) return;
      stack.add(id);
      final existingDepth = depthById[id];
      if (existingDepth == null || depth < existingDepth) {
        depthById[id] = depth;
      }
      late final List<EvolutionWithTarget> edges;
      try {
        final cache = ref.read(childrenCacheProvider);
        edges = cache[id] ?? await fetcher(id);
        if (!cache.containsKey(id)) {
          ref.read(childrenCacheProvider.notifier).setCache(id, edges);
        }
      } catch (_) {
        edges = const [];
      }
      children[id] = edges;
      for (final e in edges) {
        final targetId = e.evolution.targetId;
        final target = e.target;
        if (target != null) {
          names[target.id] = target.name;
          images[target.id] = target.imageUrl;
        }
        if (stack.contains(targetId)) {
          cycleEdges.add('$id->$targetId');
          continue;
        }
        final currentDepth = depth + 1;
        final prevDepth = depthById[targetId];
        if (prevDepth == null || currentDepth < prevDepth) {
          parentById[targetId] = id;
          depthById[targetId] = currentDepth;
        }
        if (!visited.contains(targetId)) {
          await dfs(targetId, depth + 1);
        }
      }
      stack.remove(id);
      visited.add(id);
    }
    parentById[rootId] = null;
    depthById[rootId] = 0;
    await dfs(rootId, 0);
    return EvolutionGraphData(
      rootId: rootId,
      children: children,
      cycleEdges: cycleEdges,
      names: names,
      images: images,
      depthById: depthById,
      parentById: parentById,
    );
  }
}

class VisibleDepthNotifier extends Notifier<int> {
  @override
  int build() => 1;
  void set(int value, int maxDepth) {
    if (value < 0) {
      state = 0;
    } else if (value > maxDepth) {
      state = maxDepth;
    } else {
      state = value;
    }
  }
  void increment(int maxDepth) => set(state + 1, maxDepth);
  void decrement() => set(state - 1, state);
}

final evolutionVisibleDepthProvider = NotifierProvider<VisibleDepthNotifier, int>(
  VisibleDepthNotifier.new,
);