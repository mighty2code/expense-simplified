import 'dart:math';
import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';

class RippleLoader extends StatefulWidget {
  final Widget? child;
  final bool isLoading;
  const RippleLoader({
    super.key,
    this.child,
    this.isLoading = false,
  });

  @override
  State<RippleLoader> createState() => _RippleLoaderState();
}

class _RippleLoaderState extends State<RippleLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    if (widget.isLoading) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant RippleLoader oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isLoading && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.isLoading && _controller.isAnimating) {
      Future.delayed(Duration(seconds: 1), () {
        _controller.stop();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomPaint(
      painter: RipplePainter(animation: _controller, theme: theme),
      child: Container(
        padding: EdgeInsets.all(40.w),
        child: widget.child
      ),
    );
  }
}

class RipplePainter extends CustomPainter {
  final Animation<double> animation;
  final ThemeData theme;

  RipplePainter({required this.animation, required this.theme})
    : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = theme.colorScheme.onSurface.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final double radius = min(size.width, size.height) * 0.75;
    final double progress = animation.value;

    for (int i = 0; i < 3; i++) {
      final double currentRadius = radius * (progress + i / 3);
      final double opacity = (1 - (progress + i / 3)).clamp(0.0, 1.0);
      paint.color = theme.colorScheme.onSurface.withValues(alpha: opacity * 0.6);
      canvas.drawCircle(size.center(Offset.zero), currentRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant RipplePainter oldDelegate) => true;
}
