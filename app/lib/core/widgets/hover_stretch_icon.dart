import 'package:flutter/material.dart';

class HoverStretchIcon extends StatefulWidget {
  final String assetName;
  final Axis axis;
  final Duration duration;
  final Duration repeatInterval;
  final EdgeInsetsGeometry? padding;

  final double? width;
  final double? height;
  final BoxFit? fit;
  final AlignmentGeometry alignment;
  final Alignment? anchorAlignment;
  final Color? color;
  final BlendMode? colorBlendMode;
  final String? semanticLabel;
  final bool excludeFromSemantics;
  final FilterQuality filterQuality;
  final bool isAntiAlias;
  final VoidCallback? onTap;
  final bool isInitialAnimate;
  final bool isRepeat;

  const HoverStretchIcon(
    this.assetName, {
    super.key,
    this.axis = Axis.horizontal,
    this.duration = const Duration(milliseconds: 1000),
    this.repeatInterval = const Duration(milliseconds: 1500),
    this.padding,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.anchorAlignment,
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
  State<HoverStretchIcon> createState() => _HoverStretchIconState();
}

class _HoverStretchIconState extends State<HoverStretchIcon> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  bool _isRepeating = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _animation = Tween<double>(
      begin: 0,
      end: widget.axis.isVertical ? widget.height ?? 100 : widget.width ?? 100,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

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
      await _controller.forward(from: 0);
      // await _controller.reverse();
      await Future.delayed(widget.repeatInterval);
    }

    _isRepeating = false;
  }

  void _startAnimation() => _controller.forward(from: 0);
  void _stopAnimation() => widget.isRepeat ? _isRepeating = true : _controller.reverse();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Alignment get _anchorAlignment {
    // Anchor based on axis
    return widget.anchorAlignment ?? (widget.axis == Axis.horizontal ? Alignment.centerLeft : Alignment.topCenter);
  }

  @override
  Widget build(BuildContext context) {
    Widget image = Image.asset(
      widget.assetName,
      fit: widget.fit ?? BoxFit.fill,
      alignment: widget.alignment,
      color: widget.color,
      colorBlendMode: widget.colorBlendMode,
      semanticLabel: widget.semanticLabel,
      excludeFromSemantics: widget.excludeFromSemantics,
      filterQuality: widget.filterQuality,
      isAntiAlias: widget.isAntiAlias,
    );

    if (widget.padding != null) {
      image = Padding(padding: widget.padding!, child: image);
    }

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _startAnimation(),
      onTapUp: (_) => _stopAnimation(),
      onTapCancel: _stopAnimation,
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            final double width = widget.axis.isHorizontal ? _animation.value : widget.width ?? _animation.value;
            final double height = widget.axis.isVertical ? _animation.value : widget.height ?? _animation.value;

            return Align(
              alignment: _anchorAlignment, // 👈 anchored grow direction
              child: SizedBox(width: width, height: height, child: child),
            );
          },
          child: image,
        ),
      ),
    );
  }
}

extension on Axis {
  bool get isVertical => this == Axis.vertical;
  bool get isHorizontal => this == Axis.horizontal;
}
