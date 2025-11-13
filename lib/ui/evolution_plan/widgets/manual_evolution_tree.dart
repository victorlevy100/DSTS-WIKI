// Migrated from ui/details/widgets/manual_evolution_tree.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/evolution_plan/adapters/evolution_graph_adapter.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/evolution_plan/state/evolution_plan_providers.dart';
import '../../core/ui/image_widget.dart';

class ManualEvolutionTree extends ConsumerWidget {
  final int rootDigimonId;
  final TransformationController? transformationController;
  final bool recenterRoot;
  final double? hGap;
  final double? vGap;
  const ManualEvolutionTree({
    super.key,
    required this.rootDigimonId,
    this.transformationController,
    this.recenterRoot = false,
    this.hGap,
    this.vGap,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(evolutionGraphProvider(rootDigimonId));
    final visibleDepth = ref.watch(evolutionVisibleDepthProvider);
    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Erro: $e')),
      data: (data) {
        final adapter = EvolutionGraphAdapter(data);
        adapter.build(maxDepth: visibleDepth);
        final nodesByDepth = <int, List<BuiltNode>>{};
        for (final n in adapter.builtNodes) {
          nodesByDepth.putIfAbsent(n.depth, () => []).add(n);
        }
        final maxDepth = nodesByDepth.keys.isEmpty ? 0 : nodesByDepth.keys.reduce((a,b)=>a>b?a:b);
        final columnWidth = 170.0;
        final horizontalGap = hGap ?? 80.0;
        final nodeHeight = 140.0;
        final verticalSpacing = vGap ?? 24.0;
        final positions = <int, Offset>{};
        final children = <int, List<int>>{};
        for (final e in adapter.builtEdges) {
          children.putIfAbsent(e.fromSurrogate, () => []).add(e.toSurrogate);
        }
        for (final list in children.values) { list.sort(); }
        final root = adapter.builtNodes.firstWhere((n)=>n.isRoot, orElse: ()=>adapter.builtNodes.first).surrogateId;
        double cursorY = 100.0;
        double place(int nodeId, int depth) {
          final kids = children[nodeId] ?? const <int>[];
          if (kids.isEmpty) {
            final y = cursorY;
            cursorY += nodeHeight + verticalSpacing;
            final x = depth * (columnWidth + horizontalGap) + columnWidth/2;
            positions[nodeId] = Offset(x, y);
            return y;
          } else {
            double firstY = 0, lastY = 0;
            for (var i=0; i<kids.length; i++) {
              final cy = place(kids[i], depth+1);
              if (i==0) firstY = cy;
              lastY = cy;
            }
            final y = (firstY + lastY) / 2;
            final x = depth * (columnWidth + horizontalGap) + columnWidth/2;
            positions[nodeId] = Offset(x, y);
            return y;
          }
        }
        place(root, 0);
        if (recenterRoot && transformationController != null && positions[root] != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final size = MediaQuery.of(context).size;
            final rootPos = positions[root]!;
            final dx = size.width/2 - rootPos.dx;
            final dy = size.height/2 - rootPos.dy;
            transformationController!.value = Matrix4.identity()..setTranslationRaw(dx, dy, 0);
          });
        }
        final totalWidth = (maxDepth + 1) * (columnWidth + horizontalGap) + 100;
        final totalHeight = positions.values.isEmpty
            ? 400.0
            : positions.values.map((o) => o.dy).reduce((a,b)=>a>b?a:b) + 200;
        return InteractiveViewer(
          minScale: 0.5,
            maxScale: 2.2,
            constrained: false,
            boundaryMargin: const EdgeInsets.all(300),
            transformationController: transformationController,
          child: SizedBox(
            width: totalWidth,
            height: totalHeight,
            child: Stack(children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _EdgesPainter(edges: adapter.builtEdges, positions: positions),
                ),
              ),
              for (final n in adapter.builtNodes)
                if (positions[n.surrogateId] != null)
                  Positioned(
                    left: positions[n.surrogateId]!.dx - columnWidth/2,
                    top: positions[n.surrogateId]!.dy - 75,
                    child: _TreeNode(node: n, adapter: adapter, data: data, width: columnWidth),
                  ),
            ]),
          ),
        );
      },
    );
  }
}

class _TreeNode extends StatelessWidget {
  final BuiltNode node; final EvolutionGraphAdapter adapter; final EvolutionGraphData data; final double width;
  const _TreeNode({required this.node, required this.adapter, required this.data, required this.width});
  @override
  Widget build(BuildContext context) {
    final id = node.originalId;
    final name = data.names[id] ?? '#$id';
    final image = data.images[id] ?? '';
    return Container(
      width: width,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: node.isRoot ? Colors.amber : Colors.blueGrey.shade300, width: node.isRoot ? 2 : 1),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .05), blurRadius: 4, offset: const Offset(0,2))],
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        DigimonImage(imageUrl: image, width: 65, height: 65, borderRadius: 8),
        const SizedBox(height: 6),
        Text(name, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }
}

class _EdgesPainter extends CustomPainter {
  final List<BuiltEdge> edges; final Map<int, Offset> positions;
  _EdgesPainter({required this.edges, required this.positions});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blueGrey.shade200
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..isAntiAlias = true;
    int edgeIndex = 0;
    for (final e in edges) {
      final from = positions[e.fromSurrogate];
      final to = positions[e.toSurrogate];
      if (from == null || to == null) continue;
      final path = Path();
      final midX = (from.dx + to.dx) / 2;
      final offsetY = ((edgeIndex % 5) - 2) * 6.0;
      path.moveTo(from.dx, from.dy + offsetY);
      path.cubicTo(midX, from.dy + offsetY, midX, to.dy - offsetY, to.dx, to.dy - offsetY);
      canvas.drawPath(path, paint);
      edgeIndex++;
    }
  }
  @override
  bool shouldRepaint(covariant _EdgesPainter old) => old.edges != edges || old.positions != positions;
}