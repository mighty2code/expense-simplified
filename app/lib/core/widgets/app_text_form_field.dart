import 'package:flutter/material.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';

class AppTextFormField extends StatefulWidget {
  final String label;
  final String hintText;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final bool isPassword;
  final IconData? leadingIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  const AppTextFormField({
    super.key,
    required this.label,
    required this.hintText,
    this.labelStyle,
    this.hintStyle,
    this.isPassword = false,
    this.leadingIcon,
    this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
  });

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: widget.labelStyle ??
              AppTextStyle.afacad600(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
                fontSize: 15.sp,
              ),
        ),
        8.verticalGap,
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction ?? TextInputAction.next,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          obscureText: widget.isPassword ? _obscureText : false,
          style: AppTextStyle.afacad(
            color: theme.colorScheme.onSurface,
            fontSize: 16.sp,
          ),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: widget.hintStyle ??
                AppTextStyle.afacad(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                  fontSize: 14.sp,
                ),
            prefixIcon: widget.leadingIcon != null
                ? Icon(
                    widget.leadingIcon,
                    color: isDark ? AppColors.lightGrey : AppColors.grey,
                    size: 20,
                  )
                : null,
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                      color: isDark ? AppColors.lightGrey : AppColors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
