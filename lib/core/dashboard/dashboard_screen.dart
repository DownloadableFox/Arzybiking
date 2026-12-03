import 'package:arzybiking/core/common/types.dart';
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
  final SpeedometerService _speedometerService =
      AccelerometerSpeedometerService();

  @override
  void dispose() {
    // Clean up resources held by the accelerometer service.
    if (_speedometerService is Disposable) {
      (_speedometerService as Disposable).dispose();
    }
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: Center(
        child: Speedometer(
          unit: SpeedometerUnit.kilometersPerHour,
          speedometerService: _speedometerService,
        ),
      ),
    );
  }
}