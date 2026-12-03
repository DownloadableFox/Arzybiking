import 'package:arzybiking/core/widgets/spinner_widget.dart';
import 'package:flutter/widgets.dart';
import '../theme/app_theme.dart';

enum AppButtonVariant {
  primary,
  secondary,
}

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final double height;
  final double? width;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.height = 48,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    final isPrimary = variant == AppButtonVariant.primary;
    final enabled = onPressed != null && !isLoading;

    final background = isPrimary
        ? theme.primary
        : const Color(0x00000000);

    final foreground = isPrimary
        ? theme.background
        : theme.primary;

    return SizedBox(
      width: width,
      height: height,
      child: GestureDetector(
        onTap: enabled ? onPressed : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: enabled
                ? background
                : theme.surface,
            border: Border.all(
              color: isPrimary
                  ? background
                  : theme.primary,
              width: 1,
            ),
          ),
          child: isLoading
              ? AppSpinner(
                  size: 18,
                  color: foreground,
                )
              : Text(
                  label,
                  style: TextStyle(
                    color: foreground,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.0,
                  ),
                ),
        ),
      ),
    );
  }
}