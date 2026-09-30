import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/utils/extensions/widget_extensions.dart';
import '../navigation/route_helper.dart';

class AppDialog extends StatelessWidget {
  final String title;
  final String? content;
  final String confirmButton;
  final String cancelButton;
  final VoidCallback? onTap;
  final VoidCallback? onCancel;

  const AppDialog({super.key, required this.title, this.content, required this.confirmButton, required this.cancelButton, this.onTap, this.onCancel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      contentPadding: EdgeInsets.symmetric(vertical: 20.h),
      backgroundColor: theme.colorScheme.surface,
      title: Text(title, textAlign: TextAlign.center, style: AppTextStyle.afacad300(fontSize: 22)),
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (content != null)
            Text(
              content!,
              textAlign: TextAlign.center,
    
              style: AppTextStyle.afacad(fontSize: 16, color: theme.colorScheme.onSurface.withAlpha(100)),
            ),
          20.verticalGap,
          GestureDetector(
            onTap: onTap,
            child: Text(
              confirmButton,
              style: AppTextStyle.afacad500(fontSize: 20.sp, color: AppColors.red),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 5),
            child: Divider(thickness: 1, color: theme.colorScheme.onSurface.withAlpha(20)),
          ),
          GestureDetector(
            onTap: onCancel ?? () => RouteHelper.pop(),
            child: Text(
              cancelButton,
              style: AppTextStyle.afacad(fontSize: 20.sp, color: theme.colorScheme.onSurface),
            ),
          ),
        ],
      ),
    );
  }

  static void show({
    required BuildContext context,
    required String title,
    String? content,
    required String confirmButton,
    required String cancelButton,
    final VoidCallback? onTap,
    final VoidCallback? onCancel,
  }) {
    showDialog(
      context: context,
      builder: (_) =>
          AppDialog(title: title, confirmButton: confirmButton, cancelButton: cancelButton, content: content, onTap: onTap, onCancel: onCancel),
    );
  }
}
