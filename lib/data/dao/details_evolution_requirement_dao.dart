import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';

class EvolutionRequirementWithTarget {
  final EvolutionRequirement requirement;
  final DigimonData? target;

  EvolutionRequirementWithTarget({
    required this.requirement,
    required this.target,
  });

  String? get targetImageUrl => target?.imageUrl;
  String? get targetName => target?.name;
  String get rawText => requirement.rawText;
  String get rawTextPt => requirement.rawTextPt;
}

class DigimonDetailsEvolutionRequirementDao {
  final AppDatabase db;
  DigimonDetailsEvolutionRequirementDao(this.db);

  Future<List<EvolutionRequirementWithTarget>> getRequirementsForThisDigimon(
    int digimonId,
  ) async {
    final reqs = await (db.select(
      db.evolutionRequirements,
    )..where((r) => r.targetId.equals(digimonId))).get();

    if (reqs.isEmpty) return [];

    final target = await (db.select(
      db.digimon,
    )..where((d) => d.id.equals(digimonId))).getSingleOrNull();

    // Junta todos os textos únicos dos requisitos para este Digimon
    final uniqueTexts = reqs.map((r) => r.rawText).toSet().join('\n');
    final uniqueTextsPt = reqs
        .map((r) => r.rawTextPt)
        .toSet()
        .join('\n');

    // Cria um novo EvolutionRequirement apenas para exibir o texto agrupado
    final groupedRequirement = EvolutionRequirement(
      id: reqs.first.id,
      digimonId: reqs.first.digimonId,
      targetId: reqs.first.targetId,
      rawText: uniqueTexts,
      rawTextPt: uniqueTextsPt,
    );

    return [
      EvolutionRequirementWithTarget(
        requirement: groupedRequirement,
        target: target,
      ),
    ];
  }
}
