import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/favorite/view_model/favorites_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/card_widget.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:go_router/go_router.dart';

class FavoriteScreen extends ConsumerWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(favoriteViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: LargeText(AppLocalizations.of(context)!.favoritesTitleAppBar),
      ),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text(AppLocalizations.of(context)!.favoritesErrorLoading(err.toString()))),
        data: (digimons) {
          if (digimons.isEmpty) {
            return Center(child: MediumText(AppLocalizations.of(context)!.favoritesNoData));
          }
          return ListView.builder(
            itemCount: digimons.length,
            itemBuilder: (context, idx) {
              final d = digimons[idx];
              return DigimonCard(
                name: d.name,
                imageUrl: d.imageUrl ?? '',
                onTap: () {
                  context.push('/details/${d.id}');
                },
              );
            },
          );
        },
      ),
    );
  }
}
