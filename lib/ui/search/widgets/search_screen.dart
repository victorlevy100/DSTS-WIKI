import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/language_switcher.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/favorite/view_model/favorites_provider.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/search/view_model/search_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/themes/theme_view_model.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/card_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/config/seed_state.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeViewModelProvider);
    final isLight = mode == ThemeMode.light;
    final digimons = ref.watch(searchViewModelProvider);
    final commandNotifier = ref.read(searchCommandProvider.notifier);
    final isLoading = commandNotifier.running;
    final seedStatus = ref.watch(seedStatusProvider);

    if (seedStatus.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (seedStatus.hasError) {
      return Scaffold(
        body: Center(child: Text(AppLocalizations.of(context)!.dbError)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: LargeText(AppLocalizations.of(context)!.searchTitleAppBar),
        actions: [
          const LanguageSwitcher(),
          const SizedBox(width: 12),
          IconButton(
            tooltip: isLight ? AppLocalizations.of(context)!.modeDarkTooltip : AppLocalizations.of(context)!.modeLightTooltip,
            onPressed: () =>
                ref.read(themeViewModelProvider.notifier).toggleAndPersist(),
            icon: Icon(
              isLight ? Icons.dark_mode_outlined : Icons.dark_mode,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.searchHint,
                border: const OutlineInputBorder(),
              ),
              onChanged: (q) {
                ref.read(searchViewModelProvider.notifier).search(q);
              },
            ),
          ),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            ),
          Expanded(
            child: Consumer(
              builder: (context, ref, _) {
                final favorites = ref.watch(favoritesProvider).value ?? {};
                return digimons.isEmpty && !isLoading
                    ? Center(
                        child: MediumText(AppLocalizations.of(context)!.noResultsSearch),
                      )
                    : ListView.builder(
                        itemCount: digimons.length,
                        itemBuilder: (context, idx) {
                          final d = digimons[idx];
                          final isFav = favorites.contains(d.id);
                          return DigimonCard(
                            name: d.name,
                            imageUrl: d.imageUrl ?? '',
                            isFavorite: isFav,
                            onTap: () {
                              context.push('/details/${d.id}');
                            },
                          );
                        },
                      );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
    tooltip: AppLocalizations.of(context)!.favoritesTooltip,
    child: const Icon(Icons.favorite),
    onPressed: () {
      context.push('/favorites');
    },
  ),
);
  }
}
