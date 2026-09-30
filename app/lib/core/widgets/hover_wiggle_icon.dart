import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:math';

class HoverWiggleIcon extends StatefulWidget {
  final String assetName;
  final Duration duration;
  final Duration repeatInterval;
  final EdgeInsetsGeometry? padding;

  // Same params as Image.asset
  final double? width;
  final double? height;
  final BoxFit? fit;
  final AlignmentGeometry alignment;
  final Color? color;
  final BlendMode? colorBlendMode;
  final String? semanticLabel;
  final bool excludeFromSemantics;
  final FilterQuality filterQuality;
  final bool isAntiAlias;
  final VoidCallback? onTap;
  final bool isInitialAnimate;
  final bool isRepeat;

  const HoverWiggleIcon(
    this.assetName, {
    super.key,
    this.duration = const Duration(milliseconds: 600),
    this.repeatInterval = const Duration(milliseconds: 1000),
    this.padding,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.colorBlendMode,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.filterQuality = FilterQuality.low,
    this.isAntiAlias = false,
    this.onTap,
    this.isInitialAnimate = false,
    this.isRepeat = false,
  });

  @override
  State<HoverWiggleIcon> createState() => _HoverWiggleIconState();
}

class _HoverWiggleIconState extends State<HoverWiggleIcon> with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late final AnimationController _controller;
  late final Animation<double> _wiggleAnimation;
  bool _isRepeating = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);
    _wiggleAnimation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.06), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 0.06, end: -0.06), weight: 2.5),
      TweenSequenceItem(tween: Tween(begin: -0.06, end: 0.0), weight: 1),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (widget.isInitialAnimate) _controller.forward(from: 0);
      if (widget.isRepeat) _startRepeating();
    });
  }

  Future<void> _startRepeating() async {
    if (_isRepeating) return;
    _isRepeating = true;

    while (mounted && widget.isRepeat) {
      setState(() => _isHovered = true);
      await _controller.forward(from: 0);
      setState(() => _isHovered = false);

      await Future.delayed(widget.repeatInterval);
    }

    _isRepeating = false;
  }

  void _startAnimation() {
    setState(() => _isHovered = true);
    _controller.forward(from: 0);
  }

  void _stopAnimation() {
    if (widget.isRepeat) return;
    _controller.stop();
    setState(() => _isHovered = false);
  }

  @override
  void dispose() {
    // _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget child = Image.asset(
      widget.assetName,
      width: widget.width,
      height: widget.height,
      fit: widget.fit,
      alignment: widget.alignment,
      color: widget.color,
      colorBlendMode: widget.colorBlendMode,
      semanticLabel: widget.semanticLabel,
      excludeFromSemantics: widget.excludeFromSemantics,
      filterQuality: widget.filterQuality,
      isAntiAlias: widget.isAntiAlias,
    );

    if (widget.padding != null) {
      child = Padding(padding: widget.padding!, child: child);
    }

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: widget.onTap,
      onTapDown: (_) => _startAnimation(),
      onTapUp: (_) => Future.delayed(widget.duration, _stopAnimation),
      onTapCancel: _stopAnimation,
      onLongPress: _startAnimation,
      onLongPressEnd: (_) => _stopAnimation(),
      child: AnimatedBuilder(
        animation: _wiggleAnimation,
        builder: (context, childWidget) {
          return Transform.rotate(
            angle: _wiggleAnimation.value * pi, // convert turns to radians
            child: AnimatedScale(scale: _isHovered ? 1.15 : 1.0, duration: widget.duration, curve: Curves.easeOutBack, child: childWidget),
          );
        },
        child: child,
      ),
    );
  }
}
