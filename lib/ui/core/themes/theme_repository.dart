import 'package:flutter/material.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/utils/result.dart';
import 'theme_local_datasource.dart';

abstract class ThemeRepository {
  Future<Result<ThemeMode>> loadTheme();
  Future<Result<void>> saveTheme(ThemeMode mode);
}

final class ThemeRepositoryImpl implements ThemeRepository {
  final ThemeLocalDataSource _local;
  ThemeRepositoryImpl(this._local);

  @override
  Future<Result<ThemeMode>> loadTheme() async {
    try {
      final mode = await _local.load();
      return Success(mode ?? ThemeMode.light);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<void>> saveTheme(ThemeMode mode) async {
    try {
      await _local.save(mode);
      return Success(null);
    } catch (e) {
      return Failure(e);
    }
  }
}
