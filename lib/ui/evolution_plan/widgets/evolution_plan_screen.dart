// Migrated screen wrapper for EvolutionPlan
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/evolution_plan/state/evolution_plan_providers.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/evolution_plan/widgets/evolution_plan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EvolutionPlanScreen extends ConsumerWidget {
  final int digimonId;
  const EvolutionPlanScreen({super.key, required this.digimonId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(evolutionGraphProvider(digimonId));
    return Scaffold(
      appBar: AppBar(title: const Text('Plano de Evolução')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Erro ao carregar: $e')),
        data: (_) => EvolutionPlan(rootDigimonId: digimonId),
      ),
    );
  }
}