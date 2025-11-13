import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/utils/command.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/utils/result.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/repository/digimon_provider.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';

final searchCommandProvider =
    NotifierProvider<
      Command1<List<DigimonData>, String>,
      Result<List<DigimonData>>?
    >(
      () => Command1<List<DigimonData>, String>((query, ref) async {
        final repo = ref.read(digimonRepositoryProvider);
        try {
          final result = await repo.search(query);
          return Success(result);
        } catch (e) {
          return Failure(e);
        }
      }),
    );
