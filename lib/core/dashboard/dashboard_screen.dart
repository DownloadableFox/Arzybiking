import 'package:arzybiking/features/speedometer/speed_stats_service.dart';
import 'package:arzybiking/features/speedometer/speedometer_service.dart';
import 'package:arzybiking/features/speedometer/speedometer_widget.dart';
import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Create the service once so we can dispose it when the screen is removed.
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: Center(
        child: Speedometer(speedStatsService: _speedStatsService),
      ),
    );
  }
}