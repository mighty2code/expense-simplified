import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';

class AppDropdown<T> extends StatefulWidget {
  final String label;
  final String hintText;
  final List<T> items;
  final T? value;
  final String Function(T) itemLabel;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;
  final IconData? leadingIcon;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;

  const AppDropdown({
    super.key,
    required this.label,
    required this.hintText,
    required this.items,
    required this.itemLabel,
    this.value,
    this.onChanged,
    this.validator,
    this.leadingIcon,
    this.labelStyle,
    this.hintStyle,
  });

  @override
  State<AppDropdown<T>> createState() => _AppDropdownState<T>();
}

class _AppDropdownState<T> extends State<AppDropdown<T>> {
  T? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          widget.label,
          style: widget.labelStyle ?? AppTextStyle.afacad(color: theme.colorScheme.onSurface, fontSize: 20.sp),
        ),
        SizedBox(height: Dimensions.h(10)),

        DropdownButtonFormField<T>(
          initialValue: _selectedValue,
          validator: widget.validator,
          onChanged: (val) {
            setState(() => _selectedValue = val);
            widget.onChanged?.call(val);
          },
          autovalidateMode: AutovalidateMode.onUserInteraction,
          dropdownColor: theme.colorScheme.surface,
          style: AppTextStyle.poppins(color: theme.colorScheme.onSurface, fontSize: 15.sp),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: widget.hintStyle ?? AppTextStyle.poppins(color: theme.colorScheme.onSurface.withAlpha(80), fontSize: 15.sp),
            prefixIcon: widget.leadingIcon != null ? Icon(widget.leadingIcon, color: theme.colorScheme.onSurface) : null,
            filled: true,
            fillColor: AppColors.transparent,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: theme.colorScheme.primary),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: theme.colorScheme.onSurface.withAlpha(100)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: theme.colorScheme.primary),
            ),
          ),
          icon: Icon(Icons.keyboard_arrow_down_rounded, color: theme.colorScheme.onSurface),

          items: widget.items
              .map(
                (item) => DropdownMenuItem<T>(
                  value: item,
                  child: Text(
                    widget.itemLabel(item),
                    style: AppTextStyle.poppins(color: theme.colorScheme.onSurface, fontSize: 15.sp),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
