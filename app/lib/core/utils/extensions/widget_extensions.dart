import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension DynamicWidgetExtension on dynamic {
  Widget isIncluded([bool isIncludeParent = true]) {
    if (isIncludeParent) return this;
    try {
      final child = this.child;
      if (child is Widget) return child;
    } catch (_) {
      return const SizedBox.shrink();
    }
    return const SizedBox.shrink();
  }
}

extension ConditionsExtension on Object? {
  bool get isNotNull => this != null;
  bool get isTrue => this != null && (this == true || this == 1 || this == '1' || this == 'true');
}

extension SpacingExtensions on num {
  Widget get verticalGap => SizedBox(height: h.toDouble());
  Widget get horizontalGap => SizedBox(width: w.toDouble());
}
