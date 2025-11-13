import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';
import 'package:drift/drift.dart';

class EvolutionWithTarget {
  final Evolution evolution;
  final DigimonData? target;
  final String? requirement;
  final String? requirementPt;

  EvolutionWithTarget({
    required this.evolution,
    required this.target,
    this.requirement,
    this.requirementPt,
  });

  String? get targetImageUrl => target?.imageUrl;
  String? get targetName => target?.name;
}

class DetailsEvolutionsDao {
  final AppDatabase db;
  DetailsEvolutionsDao(this.db);

  Future<List<EvolutionWithTarget>> getEvolutionsWithTarget(
    int digimonId,
  ) async {
    final evolutions = await (db.select(
      db.evolutions,
    )..where((e) => e.sourceId.equals(digimonId))).get();

    final targetIds = evolutions.map((e) => e.targetId).toSet();
    final targets = targetIds.isEmpty
        ? <DigimonData>[]
        : await (db.select(
            db.digimon,
          )..where((d) => d.id.isIn(targetIds))).get();
    final targetMap = {for (var d in targets) d.id: d};

    // Busca todos os requisitos de evolução para este digimon
    final requirements =
        await (db.select(db.evolutionRequirements)..where(
              (r) => r.digimonId.equals(digimonId) & r.targetId.isIn(targetIds),
            ))
            .get();

    // Agrupa requisitos por targetId
    final reqMap = <int, List<EvolutionRequirement>>{};
    for (final req in requirements) {
      if (req.targetId != null) {
        reqMap.putIfAbsent(req.targetId!, () => []).add(req);
      }
    }

    // Monta a lista final, agrupando por targetId e concatenando os requisitos
    return targetIds.map((targetId) {
      final target = targetMap[targetId];
      final reqs = reqMap[targetId] ?? [];
      final requirementsText = reqs.map((r) => r.rawText).toSet().join('\n');
      final requirementsTextPt = reqs.map((r) => r.rawTextPt).toSet().join('\n');
      final evolution = evolutions.firstWhere((e) => e.targetId == targetId);
      return EvolutionWithTarget(
        evolution: evolution,
        target: target,
        requirement: requirementsText,
        requirementPt: requirementsTextPt,
      );
    }).toList();
  }
}
