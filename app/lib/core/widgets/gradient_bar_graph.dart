import 'package:flutter/material.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';

class GradientBarGraph extends StatelessWidget {
  final List<double> values; // heights (0.0 - 1.0 normalized)
  final List<Color>? gradientColors; // e.g. [Colors.grey, Colors.white]
  final double barWidth;
  final double maxBarHeight;
  final double spacing;
  final BorderRadius borderRadius;
  final Color? middleColor;

  const GradientBarGraph({
    super.key,
    required this.values,
    this.gradientColors,
    this.barWidth = 10,
    this.maxBarHeight = 100,
    this.spacing = 16,
    this.borderRadius = const BorderRadius.all(Radius.circular(6)),
    this.middleColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: values.map((v) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: spacing / 2),
          width: barWidth,
          height: v * maxBarHeight,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            color: v == 0.5 ? middleColor ?? theme.colorScheme.onSurface : null,
            gradient: v == 0.5
                ? null
                : LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: gradientColors ?? [AppColors.lightGrey.withAlpha(0), theme.colorScheme.onSurface],
                  ),
          ),
        );
      }).toList(),
    );
  }
}
