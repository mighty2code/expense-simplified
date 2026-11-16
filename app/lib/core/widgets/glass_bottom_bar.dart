import 'package:flutter/material.dart';
import 'package:expense_simplified/core/utils/device_utils.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/theme/app_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';
import 'package:expense_simplified/core/utils/ui_utils.dart';

class GlassBottomNavigation extends StatefulWidget {
  final List<Widget> icons;
  final List<String> iconNames;
  final int selectedIndex;
  final Function(int) onTap;

  const GlassBottomNavigation({super.key, required this.icons, required this.iconNames, required this.selectedIndex, required this.onTap});

  @override
  State<GlassBottomNavigation> createState() => _GlassBottomNavigationState();
}

class _GlassBottomNavigationState extends State<GlassBottomNavigation> {
  bool isImpellerSupportedDevice = false;
  @override
  void initState() {
    super.initState();
    _checkImpellerSupport();
  }

  void _checkImpellerSupport() async {
    isImpellerSupportedDevice = await DeviceUtils.isImpellerSupportedDevice;
    setState(() {});
  }

  // final GlobalKey _glassContainerKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    // var glassHeight;
    // UiUtils.callAfterFrame(() {
    //   final context = _glassContainerKey.currentContext;
    //   glassHeight = context?.size?.height;
    //   Log.d("Bottom Glass Container height: $glassHeight");
    // });

    return Container(
      // key: _glassContainerKey,
      margin: EdgeInsets.symmetric(horizontal: Dimensions.w(10), vertical: 10.h),
      child: LiquidGlass(
        glassContainsChild: false,
        settings: LiquidGlassSettings(saturation: 1.05),
        shape: LiquidRoundedSuperellipse(borderRadius: Radius.circular(30.r)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30.r),
          child: GlassmorphicContainer(
            height: 95.h,
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: Dimensions.w(5), vertical: Dimensions.w(12)),
            alignment: Alignment.center,
            borderRadius: 30.r,
            linearGradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDarkMode
                  ? [Colors.white.op(0.1), Colors.white.op(0.05)]
                  : [Colors.white.op(0.25), Colors.white.op(0.1)],
            ),
            border: 1.5,
            blur: 6.5,
            borderGradient: LinearGradient(
              colors: AppThemes.isLightTheme(context) ? AppColors.selectionGradientLight : AppColors.selectionGradient,
              transform: GradientRotation(35.degree),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(widget.icons.length, (index) {
                  final isSelected = widget.selectedIndex == index;
                  return Draggable<int>(
                    data: widget.selectedIndex,
                    axis: Axis.horizontal,
                    feedback:
                        // true //glassHeight == null || glassHeight > 0
                        // ? 
                        LiquidGlass(
                            settings: LiquidGlassSettings(saturation: 1.3, lightIntensity: 10),
                            glassContainsChild: false,
                            shape: LiquidRoundedSuperellipse(borderRadius: Radius.circular(30.r)),
                            child: Container(
                              width: 78.w,
                              height: 75.h,
                              decoration: isSelected
                                  ? BoxDecoration(
                                      borderRadius: BorderRadius.circular(30.r),
                                      border: Border.all(color: theme.colorScheme.primary.op(0.75), width: 0.75),
                                      boxShadow: isImpellerSupportedDevice
                                          ? null
                                          : [BoxShadow(color: AppColors.lightestSurface.op(0.2), spreadRadius: 2, blurRadius: 2)],
                                    )
                                  : null,
                            ),
                          ).isIncluded(),
                    child: DragTarget<int>(
                      onAcceptWithDetails: (data) {
                        widget.onTap(index);
                      },
                      builder: (context, candidateData, rejectedData) {
                        return GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () => widget.onTap(index),
                          child: isSelected
                              ? LiquidGlass(
                                  glassContainsChild: false,
                                  shape: LiquidRoundedSuperellipse(borderRadius: Radius.circular(30.r)),
                                  child: BottomBarItem(isSelected: isSelected, icon: widget.icons[index], iconName: widget.iconNames[index]),
                                ).isIncluded(isImpellerSupportedDevice)
                              : BottomBarItem(isSelected: isSelected, icon: widget.icons[index], iconName: widget.iconNames[index]),
                        );
                      },
                    ),
                  );
                }),
              ),
              // ),
            ),
          ),
        ),
      ).isIncluded(isImpellerSupportedDevice),
    );
  }
}

class BottomBarItem extends StatefulWidget {
  const BottomBarItem({super.key, required this.isSelected, required this.icon, required this.iconName});

  final bool isSelected;
  final Widget icon;
  final String iconName;

  @override
  State<BottomBarItem> createState() => _BottomBarItemState();
}

class _BottomBarItemState extends State<BottomBarItem> {
  bool isSelected = false;

  @override
  void initState() {
    isSelected = widget.isSelected;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant BottomBarItem oldWidget) {
    UiUtils.callAfterFrame(() {
      setState(() {
        isSelected = widget.isSelected;
      });
    });
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      width: 75.w,
      height: 72.h,
      decoration: isSelected
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
              border: Border.all(color: theme.colorScheme.primary.op(0.75), width: 0.75),
            )
          : null,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: AnimatedScale(
              scale: isSelected ? 1.15 : 0.9,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Border / glow effect
                  if (isSelected)
                    Transform.scale(
                      scale: 1.04,
                      child: IconTheme(
                        data: IconThemeData(
                          color: theme.colorScheme.surface.op(0.5),
                          size: Dimensions.w(22),
                        ),
                        child: widget.icon,
                      ),
                    ),
                  // Main icon widget
                  IconTheme(
                    data: IconThemeData(
                      color: isSelected
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      size: Dimensions.w(22),
                    ),
                    child: widget.icon,
                  ),
                ],
              ),
            ),
          ),
          Flexible(child: 3.5.verticalGap),
          Flexible(
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (isSelected)
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 600),
                    style: AppTextStyle.afacad800(fontSize: 15.sp).copyWith(
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 1.5
                        ..color = theme.colorScheme.surface.op(0.5),
                    ),
                    child: Text(widget.iconName),
                  ),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 600),
                  style: AppTextStyle.afacad900(
                    fontSize: isSelected ? 15.sp : 14.sp,
                    color: isSelected ? (theme.colorScheme.primary) : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                  child: Text(widget.iconName),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
