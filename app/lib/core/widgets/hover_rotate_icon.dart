import 'package:flutter/material.dart';
import 'package:expense_simplified/core/utils/ui_utils.dart';

class HoverRotateIcon extends StatefulWidget {
  final String assetName;
  final Duration duration;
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

  const HoverRotateIcon(
    this.assetName, {
    super.key,
    this.duration = const Duration(seconds: 1),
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
  });

  @override
  State<HoverRotateIcon> createState() => _HoverRotateIconState();
}

class _HoverRotateIconState extends State<HoverRotateIcon> {
  bool _isHovered = false;

  @override
  void initState() {
    UiUtils.callAfterFrame(() {
      if (widget.isInitialAnimate) {
        setState(() => _isHovered = true);
        Future.delayed(widget.duration, () => setState(() => _isHovered = false));
      }
    });
    super.initState();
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
      onTapDown: (_) => setState(() => _isHovered = true),
      onTapUp: (_) => Future.delayed(widget.duration, () {
        setState(() => _isHovered = false);
      }),
      onLongPress: () => setState(() => _isHovered = true),
      onLongPressEnd: (_) => setState(() => _isHovered = false),

      child: AnimatedScale(
        scale: _isHovered ? 1.1 : 1.0,
        duration: widget.duration,
        curve: Curves.easeOutBack,
        child: AnimatedRotation(turns: _isHovered ? 1 : 0, duration: widget.duration, curve: Curves.easeInOut, child: child),
      ),
    );
  }
}
