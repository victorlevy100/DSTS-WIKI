import 'package:digimon_story_time_stranger_wiki_evolutions/ui/evolution_plan/state/evolution_plan_providers.dart';

/// Adapter para construir listas de nós e arestas (surrogate) respeitando maxDepth.
class EvolutionGraphAdapter {
  final EvolutionGraphData data;
  EvolutionGraphAdapter(this.data);

  final Map<String, int> _pathToSurrogate = {};
  final Map<int, int> _surrogateToOriginal = {};
  int _nextSurrogate = -1; // usar negativos evita colisão com ids reais positivos

  final List<BuiltNode> _builtNodes = [];
  final List<BuiltEdge> _builtEdges = [];

  List<BuiltNode> get builtNodes => List.unmodifiable(_builtNodes);
  List<BuiltEdge> get builtEdges => List.unmodifiable(_builtEdges);

  void build({required int maxDepth}) {
    _pathToSurrogate.clear();
    _surrogateToOriginal.clear();
    _nextSurrogate = -1;
    _builtNodes.clear();
    _builtEdges.clear();
    int surrogateFor(String pathKey, int originalId, int depth, {bool isRoot = false}) {
      final existing = _pathToSurrogate[pathKey];
      if (existing != null) return existing;
      final id = isRoot ? originalId : _nextSurrogate;
      if (!isRoot) _nextSurrogate -= 1;
      _pathToSurrogate[pathKey] = id;
      _surrogateToOriginal[id] = originalId;
      return id;
    }
    final queue = <_Q>[ _Q(id: data.rootId, path: '${data.rootId}', depth: 0) ];
    while (queue.isNotEmpty) {
      final cur = queue.removeAt(0);
      final currentNodeId = surrogateFor(cur.path, cur.id, cur.depth, isRoot: cur.depth == 0);
      _builtNodes.add(BuiltNode(
        surrogateId: currentNodeId,
        originalId: cur.id,
        depth: cur.depth,
        isRoot: cur.depth == 0,
      ));
      if (cur.depth >= maxDepth) continue;
      final children = data.directChildrenIds(cur.id).toList();
      for (var i = 0; i < children.length; i++) {
        final childId = children[i];
        final edgeKey = '${cur.id}->$childId';
        if (data.cycleEdges.contains(edgeKey)) continue;
        final childPath = '${cur.path}>$childId#$i';
        final childDepth = cur.depth + 1;
        final childSurrogate = surrogateFor(childPath, childId, childDepth);
        _builtEdges.add(BuiltEdge(fromSurrogate: currentNodeId, toSurrogate: childSurrogate));
        queue.add(_Q(id: childId, path: childPath, depth: childDepth));
      }
    }
  }

  int get maxAvailableDepth => data.depthById.values.fold(0, (p, e) => e > p ? e : p);
}

class BuiltNode {
  final int surrogateId;
  final int originalId;
  final int depth;
  final bool isRoot;
  const BuiltNode({required this.surrogateId, required this.originalId, required this.depth, required this.isRoot});
}

class BuiltEdge {
  final int fromSurrogate;
  final int toSurrogate;
  const BuiltEdge({required this.fromSurrogate, required this.toSurrogate});
}

class _Q {
  final int id;
  final String path;
  final int depth;
  _Q({required this.id, required this.path, required this.depth});
}