import 'dart:io';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// App Scaffold for centralized property handler and for the common backgrounds
class AppScaffold extends StatelessWidget {
  final String? title;
  final Widget? body;
  final Color? backgroundColor;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? drawer;
  final Widget? bottomNavigationBar;
  final List<Widget>? actions;
  final PreferredSizeWidget? appBar;
  final bool extendBodyBehindAppBar;
  final bool isScreenLoading;

  const AppScaffold({
    super.key,
    this.title,
    this.body,
    this.backgroundColor,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.drawer,
    this.bottomNavigationBar,
    this.actions,
    this.appBar,
    this.extendBodyBehindAppBar = false,
    this.isScreenLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AbsorbPointer(
      absorbing: isScreenLoading,
      child: Scaffold(
        extendBodyBehindAppBar: extendBodyBehindAppBar,
        backgroundColor: backgroundColor ?? theme.scaffoldBackgroundColor,
        appBar: appBar ?? (title != null ? AppBar(title: Text(title!), actions: actions) : null),
        body: AppScaffoldBody(
          isScreenLoading: isScreenLoading,
          body: body,
        ),
        floatingActionButtonLocation: floatingActionButtonLocation,
        floatingActionButton: floatingActionButton,
        drawer: drawer,
        bottomNavigationBar: bottomNavigationBar,
      ),
    );
  }
}

class AppScaffoldBody extends StatelessWidget {
  const AppScaffoldBody({
    super.key,
    this.isScreenLoading = false,
    required this.body,
  });

  final bool isScreenLoading;
  final Widget? body;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // The body of the scaffold
        // AbsorbPointer(absorbing: isScreenLoading, child:
        body ?? SizedBox(),
        // ),
        if (isScreenLoading)
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
            child: Container(
              color: Colors.black.withValues(alpha: 0.35),
              width: double.infinity,
              height: double.infinity,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: Platform.isAndroid ? CircularProgressIndicator(strokeCap: StrokeCap.round) : CupertinoActivityIndicator(radius: 20),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
