// Migrated EvolutionPlan widget
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/evolution_plan/state/evolution_plan_providers.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/evolution_plan/adapters/evolution_graph_adapter.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/evolution_plan/widgets/manual_evolution_tree.dart';

class EvolutionPlan extends ConsumerStatefulWidget {
  final int rootDigimonId;
  const EvolutionPlan({super.key, required this.rootDigimonId});
  @override
  ConsumerState<EvolutionPlan> createState() => _EvolutionPlanState();
}

class _EvolutionPlanState extends ConsumerState<EvolutionPlan> {
  EvolutionGraphAdapter? _adapter;
  bool _pendingRecenter = false;
  bool _didInitialCenter = false;
  final TransformationController _manualTc = TransformationController();
  Matrix4? _savedTransform;

  double _horizontalGap(EvolutionGraphAdapter adapter, int visibleDepth) {
    final widths = <int>[];
    for (final n in adapter.builtNodes) {
      if (n.depth < visibleDepth) {
        widths.add(adapter.data.directChildrenIds(n.originalId).length);
      }
    }
    final avg = widths.isEmpty
        ? 1
        : widths.reduce((a, b) => a + b) / widths.length;
    return (140 - (avg - 1) * 10).clamp(90.0, 160.0).toDouble();
  }

  double _verticalGap(int visibleDepth) {
    return (150 - (visibleDepth - 1) * 8).clamp(90.0, 150.0).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(evolutionGraphProvider(widget.rootDigimonId));
    final visibleDepth = ref.watch(evolutionVisibleDepthProvider);
    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) =>
          Center(child: Text('Erro ao carregar plano de evolução: $e')),
      data: (graphData) {
        _adapter ??= EvolutionGraphAdapter(graphData);
        final adapter = _adapter!;
        final maxAvailable = adapter.maxAvailableDepth;
        final depthClamped = visibleDepth > maxAvailable
            ? maxAvailable
            : visibleDepth;
        adapter.build(maxDepth: depthClamped);
        if (!_didInitialCenter) {
          _didInitialCenter = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_savedTransform != null) {
              _manualTc.value = _savedTransform!;
            } else {
              setState(() => _pendingRecenter = true);
            }
          });
        }
        if (_pendingRecenter) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _pendingRecenter = false;
            _savedTransform = _manualTc.value.clone();
          });
        }
        return Column(
          children: [
            _DepthControls(
              current: depthClamped,
              max: maxAvailable,
              onChange: (newDepth) {
                ref
                    .read(evolutionVisibleDepthProvider.notifier)
                    .set(newDepth, maxAvailable);
                setState(() => _pendingRecenter = true);
              },
            ),
            Expanded(
              child: ManualEvolutionTree(
                rootDigimonId: widget.rootDigimonId,
                transformationController: _manualTc,
                recenterRoot: _pendingRecenter,
                hGap: _horizontalGap(adapter, depthClamped),
                vGap: _verticalGap(depthClamped),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DepthControls extends StatelessWidget {
  final int current;
  final int max;
  final ValueChanged<int> onChange;
  const _DepthControls({
    required this.current,
    required this.max,
    required this.onChange,
  });
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Row(
      children: [
        Text(
          'Nível visível: $current / $max',
          style: Theme.of(context).textTheme.labelMedium,
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.remove_circle_outline),
          tooltip: 'Diminuir profundidade',
          onPressed: current > 0 ? () => onChange(current - 1) : null,
        ),
        IconButton(
          icon: const Icon(Icons.add_circle_outline),
          tooltip: 'Aumentar profundidade',
          onPressed: current < max ? () => onChange(current + 1) : null,
        ),
      ],
    ),
  );
}
