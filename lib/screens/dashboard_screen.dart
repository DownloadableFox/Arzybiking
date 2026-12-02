import 'package:arzybiking/services/speedometer_service.dart';
import 'package:arzybiking/widgets/speedometer.dart';
import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: const Center(
        child: Speedometer(
          unit: SpeedometerUnit.kilometersPerHour,
          speedometerService: GeolocatorSpeedometerService(),
        ),
      ),
    );
  }
}