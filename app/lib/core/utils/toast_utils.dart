import 'package:flutter/material.dart';
import 'package:expense_simplified/core/utils/logger.dart';
import 'package:expense_simplified/core/navigation/route_helper.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';

enum ToastType { success, error, warning, info }

/// Toast utility for displaying transient notification messages.
class ToastUtils {
  ToastUtils._();

  /// Shows a notification toast message.
  static void showToast(
    String message, {
    ToastType type = ToastType.info,
    bool isError = false, // Backwards compatibility
  }) {
    // If legacy isError flag is used, override the type
    if (isError) type = ToastType.error;

    if (type == ToastType.error) {
      Log.e('🍞 [Toast Error]: $message');
    } else {
      Log.i('🍞 [Toast]: $message');
    }
    
    // Defer the snackbar so we don't hit "build in progress" issues if called during render
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final messenger = RouteHelper.scaffoldMessengerKey.currentState;
      if (messenger == null) return;

      Color bgColor;
      IconData icon;
      
      switch (type) {
        case ToastType.error:
          bgColor = AppColors.red;
          icon = Icons.error_outline_rounded;
          break;
        case ToastType.success:
          bgColor = AppColors.green;
          icon = Icons.check_circle_outline_rounded;
          break;
        case ToastType.warning:
          bgColor = AppColors.orange;
          icon = Icons.warning_amber_rounded;
          break;
        case ToastType.info:
          bgColor = AppColors.primary;
          icon = Icons.info_outline_rounded;
          break;
      }

      messenger.hideCurrentSnackBar();
      messenger.showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          backgroundColor: bgColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          elevation: 6,
          duration: const Duration(seconds: 3),
        ),
      );
    });
  }
}
