import 'package:arzybiking/features/speedometer/speed_stats_service.dart';
import 'package:material_ui/material_ui.dart';

class Speedometer extends StatelessWidget {
  final SpeedStatsService _speedStatsService;

  const Speedometer({super.key, required this._speedStatsService});

  @override
  Widget build(BuildContext context) {
    final speedUnit = _speedStatsService.speedUnit;

    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        color: Colors.grey[300],
      ),
      child: Center(
        child: StreamBuilder<SpeedStats>(
          stream: _speedStatsService.statsStream,
          initialData: SpeedStats.zero,
          builder: (context, snapshot) {
            final stats = snapshot.data ?? SpeedStats.zero;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${stats.current.toStringAsFixed(1)} $speedUnit',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text('Avg: ${stats.average.toStringAsFixed(1)} $speedUnit'),
                Text('Max: ${stats.max.toStringAsFixed(1)} $speedUnit'),
              ],
            );
          },
        ),
      ),
    );
  }
}
