import 'package:arzybiking/core/dashboard/dashboard_card_widget.dart';
import 'package:flutter/widgets.dart';

import 'package:arzybiking/features/speedometer/speed_stats_service.dart';

class Speedometer extends StatelessWidget {
  final SpeedStatsService speedStatsService;

  const Speedometer({super.key, required this.speedStatsService});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<SpeedStats>(
      stream: speedStatsService.statsStream,
      initialData: SpeedStats.zero,
      builder: (context, snapshot) {
        final stats = snapshot.data ?? SpeedStats.zero;
        final unit = speedStatsService.speedUnit.toString();

        return DashboardCard(
          title: 'CURRENT SPEED',
          value: stats.current.toStringAsFixed(1),
          unit: unit,
          stats: {
            'AVERAGE': DashboardCardStat(
              value: stats.average.toStringAsFixed(1),
              unit: unit,
            ),
            'MAXIMUM': DashboardCardStat(
              value: stats.max.toStringAsFixed(1),
              unit: unit,
            ),
          },
        );
      },
    );
  }
}
