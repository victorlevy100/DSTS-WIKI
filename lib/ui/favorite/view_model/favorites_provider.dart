import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final favoritesProvider = AsyncNotifierProvider<FavoritesNotifier, Set<int>>(
  FavoritesNotifier.new,
);

class FavoritesNotifier extends AsyncNotifier<Set<int>> {
  static const _prefsKey = 'favorite_digimon_ids';

  @override
  Future<Set<int>> build() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList(_prefsKey)?.map(int.parse).toSet() ?? {};
    return ids;
  }

  Future<void> toggleFavorite(int digimonId) async {
    final prefs = await SharedPreferences.getInstance();
    final current = state.value ?? {};
    final updated = current.contains(digimonId)
        ? (current..remove(digimonId))
        : (current..add(digimonId));
    await prefs.setStringList(
      _prefsKey,
      updated.map((e) => e.toString()).toList(),
    );
    state = AsyncValue.data({...updated});
  }

  bool isFavorite(int digimonId) {
    return state.value?.contains(digimonId) ?? false;
  }
}
