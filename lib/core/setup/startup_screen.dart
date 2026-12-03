import 'package:arzybiking/core/dashboard/dashboard_screen.dart';
import 'package:arzybiking/core/setup/permissions_screen.dart';
import 'package:arzybiking/core/setup/permission_service.dart';
import 'package:material_ui/material_ui.dart';

class StartupScreen extends StatefulWidget {
  const StartupScreen({super.key});

  @override
  State<StartupScreen> createState() => _StartupScreenState();
}

class _StartupScreenState extends State<StartupScreen> {
  final PermissionService _permissionService = PermissionService();

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: const Center(child: CircularProgressIndicator()));
  }

  Future<void> _checkPermissions() async {
    final hasPermission = await _permissionService.checkLocationPermission();

    // Check if the widget is still mounted before navigating to another screen
    if (!mounted) return;

    if (hasPermission) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const PermissionsScreen()),
      );
    }
  }
}
