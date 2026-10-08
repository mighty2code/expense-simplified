import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';

class GradientCircles extends StatelessWidget {
  final int noOfCircles;
  final double? radius;

  /// Common spacing (applied if [spacings] not provided)
  final double? spacing;

  /// Common gradient (applied if [gradients] not provided)
  final List<Color> gradient;

  /// Custom per-circle spacing list
  final List<double>? spacings;

  /// Custom per-circle gradient list
  final List<List<Color>>? gradients;

  final Widget? child;

  const GradientCircles({
    super.key,
    this.noOfCircles = 2,
    this.radius,
    this.spacing,
    this.gradient = const [Color(0x09282E33), Color(0x04FFFFFF)],
    this.spacings,
    this.gradients,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final size = (radius ?? 175.r) * 2;
    double tempSize = size;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ...List.generate(noOfCircles, (index) {
            // Pick spacing
            final spacingValue = (spacings != null && spacings!.length > index) ? spacings![index] : (spacing ?? 25);

            // Pick gradient
            final gradientColors = (gradients != null && gradients!.length > index) ? gradients![index] : gradient;

            return Container(
              width: tempSize -= spacingValue,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: gradientColors, begin: Alignment.topCenter, end: Alignment.bottomCenter),
              ),
            );
          }),
          ?child,
        ],
      ),
    );
  }
}
