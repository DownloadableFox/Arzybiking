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
        return DashboardCard(
          title: 'TOTAL DISTANCE',
          value: '12.45',
          unit: 'km',
          stats: {
            'ELAPSED TIME': DashboardCardStat(value: '45:32', unit: 'min'),
          },
        );
      },
    );
  }
}
