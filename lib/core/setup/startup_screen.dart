import 'package:arzybiking/core/widgets/spinner_widget.dart';
import 'package:flutter/widgets.dart';

import 'package:arzybiking/core/dashboard/dashboard_screen.dart';
import 'package:arzybiking/core/setup/permissions_screen.dart';
import 'package:arzybiking/core/setup/permission_service.dart';
import 'package:arzybiking/core/theme/app_theme.dart';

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
    final theme = AppTheme.of(context);

    return ColoredBox(
      color: theme.background,
      child: Center(
        child: AppSpinner(size: 32, strokeWidth: 2, color: theme.primary),
      ),
    );
  }

  Future<void> _checkPermissions() async {
    final hasPermission = await _permissionService.checkLocationPermission();

    if (!mounted) return;

    final destination = hasPermission
        ? const DashboardScreen()
        : const PermissionsScreen();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => destination,
        transitionDuration: const Duration(milliseconds: 200),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }
}
