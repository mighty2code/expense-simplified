import 'package:flutter/material.dart';
import 'dart:math';

class GradientCircularProgressIndicator extends StatelessWidget {
  final double progress; // A value from 0.0 to 1.0
  final List<Color> colors;
  final double strokeWidth;
  final Color backgroundColor;
  final Widget? child;
  final double? radius;
  final List<Alignment>? gradientAlignment;
  final bool isLoading;

  const GradientCircularProgressIndicator({
    super.key,
    required this.progress,
    required this.colors,
    this.strokeWidth = 5,
    this.backgroundColor = Colors.grey,
    this.child,
    this.radius,
    this.gradientAlignment,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: progress), // animate from 0 → 150
      duration: Duration(milliseconds: 800),
      builder: (context, value, _) {
        return Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              painter: GradientCircularProgressPainter(progress: value, colors: colors, backgroundColor: backgroundColor, strokeWidth: strokeWidth),
              child: SizedBox(width: radius != null ? radius! * 2 : 50, height: radius != null ? radius! * 2 : 50, child: child),
            ),
            if (isLoading)
              SizedBox(
                width: (radius != null ? radius! * 2 : 50) - strokeWidth,
                height: (radius != null ? radius! * 2 : 50) - strokeWidth,
                child: CircularProgressIndicator(strokeWidth: strokeWidth, strokeCap: StrokeCap.round, backgroundColor: theme.colorScheme.surface),
              ),
          ],
        );
      },
    );
  }
}

class GradientCircularProgressPainter extends CustomPainter {
  final double progress; // A value from 0.0 to 1.0
  final List<Color> colors;
  final List<Alignment>? gradientAlignment;
  final double strokeWidth;
  final Color backgroundColor;
  final Widget? child;

  GradientCircularProgressPainter({
    required this.progress,
    required this.colors,
    this.gradientAlignment,
    this.strokeWidth = 10,
    this.backgroundColor = Colors.grey,
    this.child,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - strokeWidth / 2;
    const startAngle = -pi / 2; // Start from the top of the circle

    // 1. Draw the background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, backgroundPaint);

    // 2. Create the gradient shader
    final gradient = LinearGradient(
      colors: colors,
      begin: gradientAlignment?.first ?? Alignment.topRight,
      end: gradientAlignment?[1] ?? Alignment.bottomLeft,
    );
    final progressShader = gradient.createShader(Rect.fromCircle(center: center, radius: radius));

    // 3. Draw the progress arc with the gradient
    final progressPaint = Paint()
      ..shader = progressShader
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final sweepAngle = 2 * pi * progress; // Calculate the sweep angle based on progress
    // --- FADE AT END ---
    final endAngle = startAngle + sweepAngle;
    final endX = center.dx + radius * cos(endAngle);
    final endY = center.dy + radius * sin(endAngle);
    final endOffset = Offset(endX, endY);

    final fadePaint = Paint()
      ..shader = LinearGradient(
        colors: [
          colors.last.withValues(alpha: 0.001), // strong color
          backgroundColor.withValues(alpha: 0.01), // fade to background
        ],
      ).createShader(Rect.fromCircle(center: endOffset, radius: strokeWidth));
    canvas.drawCircle(endOffset, strokeWidth / 2, fadePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), startAngle, sweepAngle, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // Only repaint if the progress or colors change
    return (oldDelegate as GradientCircularProgressPainter).progress != progress || oldDelegate.colors != colors;
  }
}
