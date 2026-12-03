import 'dart:math' as math;

import 'package:flutter/widgets.dart';

class DashboardGrid extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final double targetAspectRatio;

  const DashboardGrid({
    super.key,
    required this.children,
    this.spacing = 12,
    this.targetAspectRatio = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final n = children.length;
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;

        // Find the column count with cells closest to the target aspect ratio.
        var bestColumns = 1;
        var bestScore = double.infinity;

        for (var c = 1; c <= n; c++) {
          final rows = (n / c).ceil();
          final cellW = (w - spacing * (c - 1)) / c;
          final cellH = (h - spacing * (rows - 1)) / rows;

          if (cellW <= 0 || cellH <= 0) continue;

          final score = (math.log(cellW / cellH) - math.log(targetAspectRatio))
              .abs();

          if (score < bestScore) {
            bestScore = score;
            bestColumns = c;
          }
        }

        final columns = bestColumns;
        final rows = (n / columns).ceil();

        return Column(
          children: [
            for (var r = 0; r < rows; r++) ...[
              if (r > 0) SizedBox(height: spacing),
              Expanded(
                child: Row(
                  children: [
                    for (var c = 0; c < columns; c++) ...[
                      if (c > 0) SizedBox(width: spacing),
                      Expanded(
                        child: () {
                          final i = r * columns + c;
                          // Empty slot keeps the cell sizes uniform.
                          return i < n ? children[i] : const SizedBox.shrink();
                        }(),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
