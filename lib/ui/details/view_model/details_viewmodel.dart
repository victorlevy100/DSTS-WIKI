import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_dedigivolutions.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_evolution_requirement_dao.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_evolutions_dao.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/repository/digimon_provider.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/view_model/details_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/favorite/view_model/favorites_provider.dart';

final digimonDetailsViewModelProvider =
    AsyncNotifierProvider.family<
      DigimonDetailsViewModel,
      DigimonDetailsState,
      int
    >(DigimonDetailsViewModel.from);

class DigimonDetailsViewModel extends AsyncNotifier<DigimonDetailsState> {
  DigimonDetailsViewModel();

  DigimonDetailsViewModel.from(this.arg);

  late final int arg;

  @override
  Future<DigimonDetailsState> build() async {
    final digimonId = arg;
    final repo = ref.read(digimonRepositoryProvider);
    final db = repo.db; // supondo que o repo tem o banco como campo
    final detailsDao = DigimonDetailsEvolutionRequirementDao(db);
    final evolutionsDao = DetailsEvolutionsDao(db);
    final dedigiDao = DetailsDeDigivolutionsDao(db);

    final digimon = await repo.getDigimonById(digimonId);
    final attributeResistances = await repo.getAttributeResistances(digimonId);
    final elementalResistances = await repo.getElementalResistances(digimonId);
    // Use o DAO para requisitos de evolução
    final evolutionRequirements = await detailsDao.getRequirementsForThisDigimon(
      digimonId,
    );
    final evolutions = await evolutionsDao.getEvolutionsWithTarget(digimonId);
    final deDigivolutions = await dedigiDao.getDeDigivolutionsWithTarget(
      digimonId,
    );
    final statsLv1 = await repo.getStats(digimonId, 1);
    final statsLv99 = await repo.getStats(digimonId, 99);

    return DigimonDetailsState(
      digimon: digimon,
      attributeResistances: attributeResistances,
      elementalResistances: elementalResistances,
      evolutionRequirements: evolutionRequirements,
      evolutions: evolutions,
      deDigivolutions: deDigivolutions,
      statsLv1: statsLv1,
      statsLv99: statsLv99,
      showLv99: false,
    );
  }

  void toggleStatsLevel() {
    state = state.whenData((s) => s.copyWith(showLv99: !s.showLv99));
  }

  bool isFavorite(Set<int> favorites) => favorites.contains(arg);

  Future<void> toggleFavorite() async {
    await ref.read(favoritesProvider.notifier).toggleFavorite(arg);
  }
}
