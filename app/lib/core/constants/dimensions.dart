import 'package:flutter_screenutil/flutter_screenutil.dart';

class Dimensions {
  static const designWidth = 430.0;
  static const designHeight = 932.0;

  static final screenWidth = ScreenUtil().screenWidth;
  static final screenHeight = ScreenUtil().screenHeight;

  static double w(double value) => screenWidth / designWidth * value;
  static double h(double value) => screenHeight / designHeight * value;
}

extension DoubleDimensionsExtension on double {
  double get h => Dimensions.h(this);
  double get w => Dimensions.w(this);
  double get r => ScreenUtil().radius(this);
  double get sp => ScreenUtil().setSp(this);
}

extension IntegerDimensionsExtension on int {
  double get h => Dimensions.h(toDouble());
  double get w => Dimensions.w(toDouble());
  double get r => ScreenUtil().radius(this);
  double get sp => ScreenUtil().setSp(this);
}
