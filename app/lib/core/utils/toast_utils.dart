import 'package:flutter/foundation.dart';
import 'package:expense_simplified/core/utils/logger.dart';

/// Toast utility for displaying transient notification messages.
///
/// Currently backed by [Log.i] and [debugPrint]; can be replaced with
/// custom overlays, Flushbar, or SnackBar as desired.
class ToastUtils {
  ToastUtils._();

  /// Shows a notification toast message.
  static void showToast(String message, {bool isError = false}) {
    if (isError) {
      Log.e('🍞 [Toast Error]: $message');
    } else {
      Log.i('🍞 [Toast]: $message');
    }
    debugPrint('[Toast]: $message');
  }
}
