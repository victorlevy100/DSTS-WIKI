import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/snackbar_widget.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/favorite/view_model/favorites_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/view_model/details_viewmodel.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/widgets/details_basic_info.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/widgets/details_dedigivolutions.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/widgets/details_description.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/widgets/details_evolution_requirements.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/widgets/details_evolutions.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/widgets/details_resistances.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/widgets/details_stats.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/image_widget.dart';
import 'package:go_router/go_router.dart';

class DigimonDetailsScreen extends ConsumerWidget {
  final int digimonId;
  const DigimonDetailsScreen({required this.digimonId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(digimonDetailsViewModelProvider(digimonId));
    final vm = ref.read(digimonDetailsViewModelProvider(digimonId).notifier);
    final ScrollController scrollController = ScrollController();

    return stateAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, stack) => Scaffold(
        body: Center(
          child: Text(
            AppLocalizations.of(context)!.detailsErrorLoading(err.toString()),
          ),
        ),
      ),
      data: (state) {
        final locale = Localizations.localeOf(context).languageCode;
        final digimon = state.digimon!;
        final description = locale == 'pt'
            ? digimon.descriptionPt
            : digimon.description;

        return Scaffold(
          appBar: AppBar(
            title: LargeText(state.digimon!.name),
            actions: [
              IconButton(
                tooltip: 'Plano de Evolução',
                icon: const Icon(Icons.account_tree_rounded),
                onPressed: () {
                  context.push('/evolution-plan/${state.digimon!.id}');
                },
              ),
              Consumer(
                builder: (context, ref, _) {
                  final favorites = ref.watch(favoritesProvider).value ?? {};
                  final vm = ref.read(
                    digimonDetailsViewModelProvider(digimonId).notifier,
                  );
                  final isFav = vm.isFavorite(favorites);

                  return IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.white,
                    ),
                    onPressed: () {
                      final wasFav = vm.isFavorite(
                        favorites,
                      ); // verifica antes de alterar
                      vm.toggleFavorite();
                      if (context.mounted) {
                        if (!wasFav) {
                          SnackbarUtils.showSuccess(
                            context,
                            AppLocalizations.of(context)!.detailsAddFavorite,
                          );
                        } else {
                          SnackbarUtils.showSuccess(
                            context,
                            AppLocalizations.of(context)!.detailsRemoveFavorite,
                          );
                        }
                      }
                    },
                  );
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DigimonImage(
                  imageUrl: state.digimon!.imageUrl ?? '',
                  size: MediaQuery.of(context).size.width * 1,
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: LargeText(
                    state.digimon!.name,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                DigimonDescription(
                  description: description ?? '',
                  wikiUrl: state.digimon!.wikiUrl ?? '',
                  scrollController: scrollController,
                ),
                DigimonBasicInfo(digimon: state.digimon!),
                DigimonResistances(
                  attributeResistances: state.attributeResistances,
                  elementalResistances: state.elementalResistances,
                ),
                DigimonEvolutionRequirements(
                  requirements: state.evolutionRequirements,
                ),
                DigimonEvolutions(evolutions: state.evolutions),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                ),
                DigimonDeDigivolutions(deDigivolutions: state.deDigivolutions),
                if (state.hasStats)
                  DigimonStats(
                    stats: state.showLv99
                        ? (state.statsLv99 ?? state.statsLv1)
                        : (state.statsLv1 ?? state.statsLv99),
                    showLv99: state.showLv99,
                    onToggle: vm.toggleStatsLevel,
                    hasLv1: state.statsLv1 != null,
                    hasLv99: state.statsLv99 != null,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
