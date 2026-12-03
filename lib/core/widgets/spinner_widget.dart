import 'package:arzybiking/core/theme/app_colors.dart';
import 'package:flutter/widgets.dart';

class AppSpinner extends StatefulWidget {
  final double size;
  final Color color;
  final double strokeWidth;

  const AppSpinner({
    super.key,
    this.size = 24,
    this.color = AppColors.primary,
    this.strokeWidth = 2,
  });

  @override
  State<AppSpinner> createState() => _AppSpinnerState();
}

class _AppSpinnerState extends State<AppSpinner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: CustomPaint(
          painter: SpinnerPainter(widget.color, widget.strokeWidth),
        ),
      ),
    );
  }
}

class SpinnerPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  SpinnerPainter(this.color, this.strokeWidth);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.square;

    canvas.drawArc(Offset.zero & size, -1.57, 4.5, false, paint);
  }

  @override
  bool shouldRepaint(SpinnerPainter oldDelegate) =>
      color != oldDelegate.color || strokeWidth != oldDelegate.strokeWidth;
}
