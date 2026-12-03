
import 'package:flutter/widgets.dart';

import 'package:arzybiking/core/theme/app_theme.dart';
import 'package:arzybiking/features/speedometer/speed_stats_service.dart';

class Speedometer extends StatelessWidget {
  final SpeedStatsService speedStatsService;

  const Speedometer({
    super.key,
    required this.speedStatsService,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final speedUnit = speedStatsService.speedUnit;

    return StreamBuilder<SpeedStats>(
      stream: speedStatsService.statsStream,
      initialData: SpeedStats.zero,
      builder: (context, snapshot) {
        final stats = snapshot.data ?? SpeedStats.zero;

        return Container(
          width: 280,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: theme.surface,
            border: Border.all(
              color: theme.secondary,
              width: 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'CURRENT SPEED',
                style: TextStyle(
                  color: theme.secondary,
                  fontSize: 12,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                stats.current.toStringAsFixed(1),
                style: TextStyle(
                  color: theme.primary,
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                speedUnit.toString(),
                style: TextStyle(
                  color: theme.secondary,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 24),

              Container(
                height: 1,
                color: theme.secondary,
              ),

              const SizedBox(height: 16),

              _SpeedStat(
                label: 'AVERAGE',
                value: stats.average,
                unit: speedUnit.toString(),
                color: theme.secondary,
              ),

              const SizedBox(height: 12),

              _SpeedStat(
                label: 'MAXIMUM',
                value: stats.max,
                unit: speedUnit.toString(),
                color: theme.secondary,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SpeedStat extends StatelessWidget {
  final String label;
  final double value;
  final String unit;
  final Color color;

  const _SpeedStat({
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 11,
            letterSpacing: 1,
          ),
        ),
        Text(
          '${value.toStringAsFixed(1)} $unit',
          style: TextStyle(
            color: color,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
