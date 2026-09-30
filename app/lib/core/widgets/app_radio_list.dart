import 'package:flutter/material.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';

/// AppRadioList
///
/// - Displays a Wrap of selectable items.
/// - Each child is a fixed-size Container (height: Dimensions.h(45), width: Dimensions.w(180))
/// with borderRadius 9.r and background: theme.colorScheme.onSurface.withOpacity(0.08).
/// - Each child shows a title using AppTextStyle.afacad(fontSize: 18.sp)
/// - Radio uses theme.colorScheme.primary for active color.
///
/// Usage:
/// AppRadioList\<String>(
/// items: ['One', 'Two', 'Three'],
/// groupValue: selectedValue,
/// onChanged: (v) => setState(() => selectedValue = v),
/// )

class AppRadioList<T> extends StatelessWidget {
  final List<T> items;
  final T? groupValue;
  final ValueChanged<T?> onChanged;
  final String Function(T) titleBuilder;
  final EdgeInsetsGeometry spacing;

  const AppRadioList({
    super.key,
    required this.items,
    required this.groupValue,
    required this.onChanged,
    this.titleBuilder = _defaultTitleBuilder,
    this.spacing = const EdgeInsets.all(8.0),
  });

  static String _defaultTitleBuilder(dynamic v) => v?.toString() ?? '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Wrap(
        spacing: 20.w,
        runSpacing: 20.h,
        children: items.map((item) {
          final isSelected = item == groupValue;

          return GestureDetector(
            onTap: () => onChanged(item),
            child: Container(
              height: 45.h,
              width: 180.w,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurface.op(0.08),
                borderRadius: BorderRadius.circular(9.r),
                // border: isSelected ? Border.all(color: theme.colorScheme.primary, width: 1) : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      titleBuilder(item),
                      style: AppTextStyle.afacad(fontSize: 18.sp),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  // Radio that automatically picks primary color
                  RadioGroup<T>(
                    groupValue: item,
                    onChanged: onChanged,
                    child: Icon(
                      isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                      color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurface.op(0.15),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
