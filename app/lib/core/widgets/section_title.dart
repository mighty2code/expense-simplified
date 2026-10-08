import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/utils/extensions/widget_extensions.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        22.horizontalGap,
        Text(title, style: AppTextStyle.afacad700(fontSize: 24.sp)),
      ],
    );
  }
}
