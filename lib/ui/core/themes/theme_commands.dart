import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/utils/command.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/utils/result.dart';
import 'theme_local_datasource.dart';
import 'theme_repository.dart';

// Provider do repositório
final themeRepositoryProvider = Provider<ThemeRepository>(
  (ref) => ThemeRepositoryImpl(ThemeLocalDataSourceImpl()),
);

// Command para carregar o tema salvo (Result<ThemeMode>)
final loadThemeCommandProvider =
    NotifierProvider<Command0<ThemeMode>, Result<ThemeMode>?>(() {
      final repo = ThemeRepositoryImpl(ThemeLocalDataSourceImpl());
      return Command0<ThemeMode>(() => repo.loadTheme());
    });

// Command para salvar o tema escolhido (Result<void>)
final saveThemeCommandProvider =
    NotifierProvider<Command1<void, ThemeMode>, Result<void>?>(() {
      final repo = ThemeRepositoryImpl(ThemeLocalDataSourceImpl());
      return Command1<void, ThemeMode>((mode, ref) => repo.saveTheme(mode));
    });
