import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';

class DeDigivolutionWithTarget {
  final DeDigivolution deDigivolution;
  final DigimonData? target;

  DeDigivolutionWithTarget({
    required this.deDigivolution,
    required this.target,
  });

  String? get targetImageUrl => target?.imageUrl;
  String? get targetName => target?.name;
}

class DetailsDeDigivolutionsDao {
  final AppDatabase db;
  DetailsDeDigivolutionsDao(this.db);

  Future<List<DeDigivolutionWithTarget>> getDeDigivolutionsWithTarget(
    int digimonId,
  ) async {
    final dedigis = await (db.select(
      db.deDigivolutions,
    )..where((d) => d.sourceId.equals(digimonId))).get();

    final targetIds = dedigis.map((d) => d.targetId).toSet();
    final targets = targetIds.isEmpty
        ? <DigimonData>[]
        : await (db.select(
            db.digimon,
          )..where((d) => d.id.isIn(targetIds))).get();
    final targetMap = {for (var d in targets) d.id: d};

    return dedigis.map((d) {
      final target = targetMap[d.targetId];
      return DeDigivolutionWithTarget(deDigivolution: d, target: target);
    }).toList();
  }
}
