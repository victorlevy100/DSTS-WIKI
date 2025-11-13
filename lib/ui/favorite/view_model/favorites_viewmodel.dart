import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/repository/digimon_provider.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';
import 'favorites_provider.dart';

final favoriteViewModelProvider =
    AsyncNotifierProvider<FavoriteViewModel, List<DigimonData>>(
      FavoriteViewModel.new,
    );

class FavoriteViewModel extends AsyncNotifier<List<DigimonData>> {
  @override
  Future<List<DigimonData>> build() async {
    final ids = await ref.watch(favoritesProvider.future);
    if (ids.isEmpty) return [];
    final repo = ref.read(digimonRepositoryProvider);
    return repo.getByIds(ids.toList());
  }
}
