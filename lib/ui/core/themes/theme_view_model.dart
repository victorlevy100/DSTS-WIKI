import 'package:digimon_story_time_stranger_wiki_evolutions/utils/result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme_commands.dart';
import 'theme_repository.dart';

final themeViewModelProvider = NotifierProvider<ThemeViewModel, ThemeMode>(
  ThemeViewModel.new,
);

class ThemeViewModel extends Notifier<ThemeMode> {
  late final ThemeRepository _repo = ref.read(themeRepositoryProvider);

  @override
  ThemeMode build() {
    // Valor inicial rápido
    Future.microtask(_hydrate);
    return ThemeMode.light;
  }

  Future<void> _hydrate() async {
    final r = await _repo.loadTheme();
    // Ignora erro silenciosamente e mantém fallback
    if (r is Success<ThemeMode>) {
      final mode = (r).value;
      state = mode;
    }
  }

  // Aplica imediatamente na UI (otimista)
  void apply(ThemeMode mode) {
    state = mode;
  }

  // Alterna e persiste via Command
  Future<void> toggleAndPersist() async {
    final next = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    state = next; // otimista
    await ref.read(saveThemeCommandProvider.notifier).execute(next);
  }
}
