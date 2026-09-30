import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';

/// Shared app bar widget. Uses [Navigator.of(context).pop()] —
/// no GetX dependency.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final Color? backgroundColor;
  final VoidCallback? onBack;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.backgroundColor,
    this.onBack,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: backgroundColor ?? Colors.transparent,
      surfaceTintColor: backgroundColor ?? Colors.transparent,
      elevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: false,
      leadingWidth: Dimensions.w(70),
      leading: showBack
          ? GestureDetector(
              onTap: onBack ?? () => Navigator.of(context).pop(),
              child: Container(
                margin: const EdgeInsets.only(left: 20),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: theme.colorScheme.onSurface.withAlpha(125)),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: Dimensions.h(18),
                  color: theme.colorScheme.onSurface,
                ),
              ),
            )
          : null,
      title: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Text(
          title,
          style: AppTextStyle.afacad700(fontSize: 24.sp, color: theme.colorScheme.onSurface),
        ),
      ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
