import 'package:flutter/material.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 52.w,
          height: 52.w,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: AppColors.buttonGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.25),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(
            Icons.account_balance_wallet_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
        20.verticalGap,
        Text(
          title,
          style: AppTextStyle.afacad700(fontSize: 32).copyWith(
            color: theme.colorScheme.onSurface,
            letterSpacing: -0.5,
          ),
        ),
        6.verticalGap,
        Text(
          subtitle,
          style: AppTextStyle.afacad(fontSize: 16).copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}
