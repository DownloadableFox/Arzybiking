import 'package:flutter/widgets.dart';

import 'app_colors.dart';

class AppThemeData {
  final Color background;
  final Color surface;
  final Color primary;
  final Color secondary;

  const AppThemeData({
    required this.background,
    required this.surface,
    required this.primary,
    required this.secondary,
  });

  static const dark = AppThemeData(
    background: AppColors.background,
    surface: AppColors.surface,
    primary: AppColors.primary,
    secondary: AppColors.secondary,
  );
}

class AppTheme extends InheritedWidget {
  final AppThemeData data;

  const AppTheme({super.key, required this.data, required super.child});

  static AppThemeData of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<AppTheme>();
    assert(result != null, 'No AppTheme found');

    return result!.data;
  }

  @override
  bool updateShouldNotify(AppTheme oldWidget) => data != oldWidget.data;
}
