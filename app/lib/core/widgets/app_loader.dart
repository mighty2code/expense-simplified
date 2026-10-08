import 'dart:io';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:expense_simplified/core/utils/extensions.dart';

/// Global loader overlay — wraps the MaterialApp body in [AppLoader].
/// Controlled via [AppLoadingController] which uses a plain [ValueNotifier]
/// (no GetX dependency).
///
/// Usage:
/// ```dart
/// AppLoadingController.start();   // show spinner
/// AppLoadingController.stop();    // hide spinner
/// ```
class AppLoader extends StatelessWidget {
  final Widget? child;
  const AppLoader({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppLoadingController._notifier,
      builder: (_, isLoading, _) {
        return Stack(
          children: [
            AbsorbPointer(absorbing: isLoading, child: child),
            if (isLoading)
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
                child: Container(
                  color: Colors.black.op(0.35),
                  width: double.infinity,
                  height: double.infinity,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Platform.isAndroid
                          ? const CircularProgressIndicator(strokeCap: StrokeCap.round)
                          : const CupertinoActivityIndicator(radius: 20),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Lightweight loading state controller — pure Flutter, no GetX.
class AppLoadingController {
  AppLoadingController._();

  static final ValueNotifier<bool> _notifier = ValueNotifier(false);

  static bool get isLoading => _notifier.value;

  static void start() {
    _notifier.value = true;
    debugPrint('Started Loading... [AppLoadingController.start]');
  }

  static void stop() {
    _notifier.value = false;
    debugPrint('Stopped Loading... [AppLoadingController.stop]');
  }
}
