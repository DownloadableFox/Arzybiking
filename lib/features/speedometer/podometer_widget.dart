import 'package:arzybiking/core/dashboard/dashboard_card_widget.dart';
import 'package:flutter/widgets.dart';

import 'package:arzybiking/features/speedometer/speed_stats_service.dart';

class Podometer extends StatelessWidget {
  final SpeedStatsService speedStatsService;

  const Podometer({super.key, required this.speedStatsService});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<SpeedStats>(
      stream: speedStatsService.statsStream,
      initialData: SpeedStats.zero,
      builder: (context, snapshot) {
        final stats = snapshot.data ?? SpeedStats.zero;
        final unit = speedStatsService.speedUnit.distanceLabel;
        final elapsed = stats.elapsed;

        return DashboardCard(
          title: 'TOTAL DISTANCE',
          value: stats.distance.toStringAsFixed(2),
          unit: unit,
          stats: {
            'ELAPSED TIME': DashboardCardStat(value: _formatDuration(elapsed)),
          },
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m ${seconds}s';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }
}
