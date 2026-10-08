import 'package:flutter/material.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';

class Selection extends StatelessWidget {
  final Widget child;
  final bool isSelected;
  final double borderWidth;
  final double? width;
  final double? height;
  final VoidCallback? onSelect;
  final List<Color>? selectionGradient;
  final Color? backgroundColor;
  final Alignment? begin, end;
  final double? borderRadius;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double? rotation;

  const Selection({
    super.key,
    required this.child,
    this.borderWidth = 2,
    this.width,
    this.height,
    this.isSelected = false,
    this.onSelect,
    this.selectionGradient,
    this.backgroundColor,
    this.begin,
    this.end,
    this.borderRadius,
    this.margin,
    this.padding,
    this.rotation,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = AppThemes.isLightTheme(context);
    return GestureDetector(
      onTap: onSelect,
      child: Container(
        width: width,
        height: height,
        margin: margin,
        padding: EdgeInsets.all(borderWidth),
        decoration: isSelected
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius ?? 40.r),
                gradient: LinearGradient(
                  begin: begin ?? Alignment.topCenter,
                  end: end ?? Alignment.bottomCenter,
                  transform: begin != null && end != null ? null : GradientRotation(rotation ?? 160.degree),
                  colors: selectionGradient ?? (isLight ? AppColors.selectionGradientLight : AppColors.selectionGradient),
                  stops: selectionGradient?.length == 2
                      ? [0, 1]
                      : selectionGradient?.length == 3
                      ? [0.0, 0.5, 1.0]
                      : [0.0, 0.5, 1.0],
                ),
              )
            : null,
        child: Container(
          decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(borderRadius ?? 40.r - borderWidth)),
          child: Container(
            decoration: BoxDecoration(
              color: isLight && isSelected ? AppColors.transparent : backgroundColor,
              borderRadius: BorderRadius.circular(borderRadius ?? 40.r - borderWidth),
            ),
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}
