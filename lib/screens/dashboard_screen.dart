import 'package:arzybiking/services/disposable_service.dart';
import 'package:arzybiking/services/speedometer_service.dart';
import 'package:arzybiking/widgets/speedometer.dart';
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
    if (_speedometerService is DisposableService) {
      (_speedometerService as DisposableService).dispose();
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