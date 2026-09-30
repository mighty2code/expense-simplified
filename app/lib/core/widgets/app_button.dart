import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.title,
    this.width,
    this.height,
    this.color,
    this.borderRadius,
    this.padding,
    this.titleStyle,
    this.onTap,
    this.trailingIcon,
  });

  final VoidCallback? onTap;
  final String title;
  final double? width;
  final double? height;
  final Color? color;
  final double? borderRadius;
  final EdgeInsets? padding;
  final TextStyle? titleStyle;
  final Widget? trailingIcon;

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);

    return SizedBox(
      width: width,
      height: height,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: Dimensions.h(60),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius ?? 17.r),
            color: color,
            gradient: color == null ? LinearGradient(colors: AppColors.buttonGradient) : null,
          ),
          child: Container(
            padding: trailingIcon != null ? padding ?? EdgeInsets.only(left: Dimensions.w(30), right: Dimensions.w(20)) : null,
            child: Row(
              mainAxisAlignment: trailingIcon != null ? MainAxisAlignment.spaceBetween : MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: titleStyle ?? AppTextStyle.afacad500(color: AppColors.white, fontSize: 20.sp),
                ),
                ?trailingIcon,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
