import 'package:flutter/material.dart';

class UiUtils {
  static void callAfterFrame(VoidCallback callback) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      callback.call();
    });
  }
}
