import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';

class AppTabBar extends StatefulWidget {
  final List<String> tabs;
  final int initialIndex;
  final double? height;
  final double? borderRadius;
  final Color? borderColor;
  final Color? backgroundColor;
  final Function(int index) onTabChanged;

  const AppTabBar({
    super.key,
    required this.tabs,
    required this.onTabChanged,
    this.initialIndex = 0,
    this.height,
    this.borderRadius,
    this.borderColor,
    this.backgroundColor,
  });

  @override
  State<AppTabBar> createState() => _AppTabBarState();
}

class _AppTabBarState extends State<AppTabBar> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: (widget.height ?? Dimensions.h(65)) + Dimensions.h(10),
      padding: EdgeInsets.all(Dimensions.h(5)),
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? theme.colorScheme.onSurface.withAlpha(20),
        border: Border.all(color: widget.borderColor ?? AppColors.transparent),
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 22.r),
      ),
      child: Row(
        children: List.generate(widget.tabs.length, (index) {
          final isSelected = selectedIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                if (selectedIndex != index) {
                  setState(() => selectedIndex = index);
                  widget.onTabChanged(index);
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                decoration: BoxDecoration(
                  color: isSelected ? theme.colorScheme.primary : AppColors.transparent,
                  borderRadius: BorderRadius.circular((widget.borderRadius ?? 22.r) - 2),
                ),
                alignment: Alignment.center,
                child: Text(
                  widget.tabs[index],
                  style: AppTextStyle.afacad500(fontSize: 22.sp, color: isSelected ? AppColors.white : theme.colorScheme.onSurface.withAlpha(125)),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
