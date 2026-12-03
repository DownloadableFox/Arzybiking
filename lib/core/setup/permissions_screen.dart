import 'package:arzybiking/core/setup/permission_service.dart';
import 'package:material_ui/material_ui.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  final PermissionService _permissionService = PermissionService();

  bool _hasPermission = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_loading) const CircularProgressIndicator(),

            if (!_loading && !_hasPermission)
              Column(
                children: [
                  Text(
                    'ArzyBiking requires location permission to function properly.',
                  ),
                  Text('Please grant permission to continue.'),
                ],
              ),

            ElevatedButton(
              onPressed: _requestPermission,
              child: const Text('Request Permission'),
            ),

            if (!_loading && _hasPermission) const Text('Permission granted!'),
          ],
        ),
      ),
    );
  }

  Future<void> _checkPermission() async {
    final hasPermission = await _permissionService.checkLocationPermission();

    setState(() {
      _hasPermission = hasPermission;
      _loading = false;
    });
  }

  Future<void> _requestPermission() async {
    setState(() {
      _loading = true;
    });

    final hasPermission = await _permissionService.requestLocationPermission();

    setState(() {
      _hasPermission = hasPermission;
      _loading = false;
    });
  }
}
