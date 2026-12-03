import 'package:arzybiking/core/widgets/button_widget.dart';
import 'package:arzybiking/core/widgets/spinner_widget.dart';
import 'package:flutter/widgets.dart';

import 'package:arzybiking/core/dashboard/dashboard_screen.dart';
import 'package:arzybiking/core/setup/permission_service.dart';
import 'package:arzybiking/core/theme/app_theme.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  final PermissionService _permissionService = PermissionService();

  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return ColoredBox(
      color: theme.background,
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_loading) ...[
                  const Center(child: AppSpinner(size: 32, strokeWidth: 2)),
                ] else ...[
                  Text(
                    'LOCATION PERMISSION REQUIRED',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: theme.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'ArzyBiking requires location permission to function properly.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: theme.secondary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    'Please grant permission to continue.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: theme.secondary, fontSize: 14),
                  ),

                  const SizedBox(height: 32),

                  AppButton(
                    label: 'REQUEST PERMISSION',
                    onPressed: _requestPermission,
                    isLoading: _loading,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _checkPermission() async {
    final hasPermission = await _permissionService.checkLocationPermission();

    if (!mounted) return;

    if (hasPermission) {
      _navigateToDashboard();
      return;
    }

    setState(() {
      _loading = false;
    });
  }

  Future<void> _requestPermission() async {
    setState(() {
      _loading = true;
    });

    final hasPermission = await _permissionService.requestLocationPermission();

    if (!mounted) return;

    if (hasPermission) {
      _navigateToDashboard();
      return;
    }

    setState(() {
      _loading = false;
    });
  }

  void _navigateToDashboard() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => const DashboardScreen(),
        transitionDuration: const Duration(milliseconds: 200),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }
}
