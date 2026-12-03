import 'package:flutter/widgets.dart';

import 'package:arzybiking/core/theme/app_theme.dart';
import 'package:arzybiking/features/speedometer/speed_stats_service.dart';
import 'package:arzybiking/features/speedometer/speedometer_service.dart';
import 'package:arzybiking/features/speedometer/speedometer_widget.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final AccelerometerSpeedometerService _speedometerService =
      AccelerometerSpeedometerService();

  late final SpeedStatsService _speedStatsService = SpeedStatsService(
    speedUnit: SpeedUnit.kilometersPerHour,
    speedometerService: _speedometerService,
  );

  @override
  void dispose() {
    _speedStatsService.dispose();
    _speedometerService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return SafeArea(
      child: ColoredBox(
        color: theme.background,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 600;

              return Flex(
                direction: isWide ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Speedometer(speedStatsService: _speedStatsService),
                  ),
                  SizedBox(width: isWide ? 12 : 0, height: isWide ? 0 : 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: theme.surface,
                        border: Border.all(color: theme.secondary, width: 1),
                      ),
                      child: Center(
                        child: Text(
                          'MAP',
                          style: TextStyle(color: theme.primary),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
