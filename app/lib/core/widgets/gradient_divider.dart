import 'package:flutter/material.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_theme.dart';

class GradientDivider extends StatelessWidget {
  final double? height, indent, endIndent;
  final List<Color>? colors;
  final bool isReversed;
  const GradientDivider({super.key, this.colors, this.height, this.indent, this.endIndent, this.isReversed = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 2,
      margin: EdgeInsets.only(left: indent ?? 0, right: endIndent ?? 0),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: getGradient(context), stops: [0, 1], begin: Alignment.centerLeft, end: Alignment.centerRight),
      ),
    );
  }

  List<Color> getGradient(BuildContext context) {
    final theme = Theme.of(context);

    if (isReversed) {
      return (colors ??
              [theme.colorScheme.onSurface.withAlpha(100), (AppThemes.isDarkTheme(context) ? Color(0xFF0B1218) : AppColors.white).withAlpha(50)])
          .reversed
          .toList();
    } else {
      return colors ??
          [theme.colorScheme.onSurface.withAlpha(100), (AppThemes.isDarkTheme(context) ? Color(0xFF0B1218) : AppColors.white).withAlpha(50)];
    }
  }
}
