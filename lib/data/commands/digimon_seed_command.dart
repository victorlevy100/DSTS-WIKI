import 'package:digimon_story_time_stranger_wiki_evolutions/data/repository/digimon_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/utils/command.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/utils/result.dart';

final seedDigimonDbCommandProvider = Provider<Command0<void>>((ref) {
  final repo = ref.read(digimonRepositoryProvider);
  return Command0<void>(() async {
    try {
      await repo.seedFromAssetsIfEmpty();
      return Success(null);
    } catch (e) {
      return Failure(e);
    }
  });
});
