// filepath: c:\Repositorio\digimon_wiki_evolutions\digimon_story_time_stranger_wiki_evolutions\lib\main.dart
import 'package:digimon_story_time_stranger_wiki_evolutions/data/repository/digimon_provider.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/locale_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'router/app_router.dart';
import 'ui/core/themes/app_theme.dart';
import 'ui/core/themes/theme_view_model.dart';
import 'data/db/app_database.dart';
import 'data/repository/digimon_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();
  final repo = DigimonRepository(db);
  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        digimonRepositoryProvider.overrideWithValue(repo),
      ],
      child: const App(),
    ),
  );
}

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeViewModelProvider);
    final locale = ref.watch(localeProvider);
    return MaterialApp.router(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('pt')],
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: mode,
      routerConfig: appRouter,
    );
  }
}
