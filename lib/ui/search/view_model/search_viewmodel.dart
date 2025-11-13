import 'package:digimon_story_time_stranger_wiki_evolutions/config/seed_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/utils/command.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/utils/result.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/repository/digimon_provider.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';

// Provider para o Command de busca
final searchCommandProvider =
    NotifierProvider<SearchCommand, Result<List<DigimonData>>?>(
      SearchCommand.new,
    );

class SearchCommand extends Command1<List<DigimonData>, String> {
  SearchCommand()
    : super((query, ref) async {
        final repo = ref.read(digimonRepositoryProvider);
        return Success(await repo.search(query));
      });
}

final searchViewModelProvider =
    NotifierProvider<SearchViewModel, List<DigimonData>>(SearchViewModel.new);

class SearchViewModel extends Notifier<List<DigimonData>> {
  Result<List<DigimonData>>? lastResult;

  @override
  List<DigimonData> build() => [];

  Future<void> search(String query) async {
    final seedStatus = ref.read(seedStatusProvider);
    if (seedStatus.isLoading || seedStatus.hasError) {
      // Não busca se o seed está carregando ou com erro
      return;
    }
    if (query.trim().isEmpty) {
      state = [];
      return;
    }
    final command = ref.read(searchCommandProvider.notifier);
    await command.execute(query);
    final result = ref.read(searchCommandProvider);
    lastResult = result;
    if (result is Success<List<DigimonData>>) {
      state = result.value;
    } else {
      state = [];
    }
  }
}
