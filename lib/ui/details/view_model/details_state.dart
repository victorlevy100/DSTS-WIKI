import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_dedigivolutions.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_evolution_requirement_dao.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_evolutions_dao.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';

class DigimonDetailsState {
  final DigimonData? digimon;
  final List<AttributeResistanceData> attributeResistances;
  final List<ElementalResistanceData> elementalResistances;
  final List<EvolutionRequirementWithTarget> evolutionRequirements;
  final List<EvolutionWithTarget> evolutions;
  final List<DeDigivolutionWithTarget> deDigivolutions;
  final Stat? statsLv1;
  final Stat? statsLv99;
  final bool showLv99;

  DigimonDetailsState({
    required this.digimon,
    required this.attributeResistances,
    required this.elementalResistances,
    required this.evolutionRequirements,
    required this.evolutions,
    required this.deDigivolutions,
    required this.statsLv1,
    required this.statsLv99,
    required this.showLv99,
  });

  DigimonDetailsState copyWith({bool? showLv99}) => DigimonDetailsState(
    digimon: digimon,
    attributeResistances: attributeResistances,
    elementalResistances: elementalResistances,
    evolutionRequirements: evolutionRequirements,
    evolutions: evolutions,
    deDigivolutions: deDigivolutions,
    statsLv1: statsLv1,
    statsLv99: statsLv99,
    showLv99: showLv99 ?? this.showLv99,
  );

  Stat? get statToShow {
    if (showLv99) {
      return statsLv99 ?? statsLv1;
    } else {
      return statsLv1 ?? statsLv99;
    }
  }

  bool get hasStats => statsLv1 != null || statsLv99 != null;
}
