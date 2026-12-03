import 'package:flutter/widgets.dart';

import 'package:arzybiking/core/setup/startup_screen.dart';
import 'package:arzybiking/core/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: AppThemeData.dark.primary,
      debugShowCheckedModeBanner: false,

      // Defines how pages are created during navigation.
      pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) {
        return PageRouteBuilder<T>(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) {
            return builder(context);
          },
        );
      },

      builder: (context, child) {
        return AppTheme(data: AppThemeData.dark, child: child!);
      },

      home: const StartupScreen(),
    );
  }
}
