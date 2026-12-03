import 'package:arzybiking/features/speedometer/podometer_widget.dart';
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
              final isWide = constraints.maxWidth >= 700;

              return Flex(
                direction: isWide ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // LEFT: Dashboard cards
                  Expanded(
                    flex: 2,
                    child: LayoutBuilder(
                      builder: (context, cardConstraints) {
                        final columns = cardConstraints.maxWidth >= 420 ? 2 : 1;

                        return GridView(
                          padding: EdgeInsets.zero,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columns,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: columns == 2 ? 1.0 : 1.5,
                              ),
                          children: [
                            Speedometer(speedStatsService: _speedStatsService),
                            Podometer(speedStatsService: _speedStatsService),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 12, height: 12),

                  // RIGHT: Map
                  Expanded(
                    flex: 3,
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
