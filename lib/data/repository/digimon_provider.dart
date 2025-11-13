import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../db/app_database.dart';
import 'digimon_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) => AppDatabase());

final digimonRepositoryProvider = Provider<DigimonRepository>(
  (ref) => DigimonRepository(ref.read(databaseProvider)),
);
