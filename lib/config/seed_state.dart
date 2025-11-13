import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/repository/digimon_provider.dart';

class SeedStatusNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {
    final repo = ref.read(digimonRepositoryProvider);
    await repo.seedFromAssetsIfEmpty();
  }
}

final seedStatusProvider = AsyncNotifierProvider<SeedStatusNotifier, void>(
  SeedStatusNotifier.new,
);
