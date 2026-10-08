import 'package:flutter/material.dart';
import 'package:expense_simplified/core/utils/parser.dart';

/// RouteHelper — centralises all navigation using Flutter's built-in
/// NavigatorState. A single [navigatorKey] is assigned to MaterialApp,
/// giving access to push/pop from anywhere without context.
///
/// Provides a nested [dashboardNavigatorKey] for the inner dashboard
/// navigator (back-stack is isolated from the root navigator).
class RouteHelper {
  RouteHelper._();

  // ─────────────────────────────────────────────
  // Root Navigator
  // ─────────────────────────────────────────────
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

  static NavigatorState? get _nav => navigatorKey.currentState;
  static BuildContext? get context => navigatorKey.currentContext;

  // ─────────────────────────────────────────────
  // Root navigation
  // ─────────────────────────────────────────────

  /// Push a named route onto the root navigator.
  static Future<T?> pushNamed<T>(String routeName, {Object? arguments}) {
    return _nav?.pushNamed<T>(routeName, arguments: arguments) ?? Future.value(null);
  }

  /// Replace the current route with [routeName].
  static Future<T?> pushReplacementNamed<T, TO>(
    String routeName, {
    TO? result,
    Object? arguments,
  }) {
    return _nav?.pushReplacementNamed<T, TO>(
          routeName,
          result: result,
          arguments: arguments,
        ) ??
        Future.value(null);
  }

  /// Push [routeName] and clear all previous routes.
  static Future<T?> pushNamedAndRemoveUntil<T>(String routeName, {Object? arguments}) {
    return _nav?.pushNamedAndRemoveUntil<T>(
          routeName,
          (route) => false,
          arguments: arguments,
        ) ??
        Future.value(null);
  }

  /// Push a widget directly (no route name needed).
  static Future<T?> push<T>(Widget screen) {
    return _nav?.push<T>(MaterialPageRoute(builder: (_) => screen)) ?? Future.value(null);
  }

  /// Pop the top route. Optionally pass a [result].
  static void pop<T>([T? result]) {
    if (_nav?.canPop() ?? false) _nav!.pop<T>(result);
  }

  /// Returns true if the root navigator can pop.
  static bool canPop() => _nav?.canPop() ?? false;

  // ─────────────────────────────────────────────
  // Root arguments helpers
  // ─────────────────────────────────────────────

  /// Raw arguments from the current root route.
  static dynamic get arguments {
    try {
      final ctx = context;
      if (ctx == null) return null;
      return ModalRoute.of(ctx)?.settings.arguments;
    } catch (_) {
      return null;
    }
  }

  /// Typed argument lookup — returns null if key absent or type mismatch.
  static T? getArgument<T>(String key) {
    final arg = Parser.toMap(arguments);
    if (arg == null) return null;
    final value = arg[key];
    if (value is T) return value;
    return null;
  }

  static String getString(String key, {String defaultValue = ''}) =>
      getArgument<String>(key) ?? defaultValue;

  static int getInt(String key, {int defaultValue = 0}) =>
      getArgument<int>(key) ?? defaultValue;

  static double getDouble(String key, {double defaultValue = 0.0}) =>
      getArgument<double>(key) ?? defaultValue;

  static bool getBool(String key, {bool defaultValue = false}) =>
      getArgument<bool>(key) ?? defaultValue;

  // ─────────────────────────────────────────────
  // Dashboard nested Navigator
  // ─────────────────────────────────────────────
  static final GlobalKey<NavigatorState> dashboardNavigatorKey =
      GlobalKey<NavigatorState>();

  static final DashboardRouteObserver dashboardObserver = DashboardRouteObserver();

  static NavigatorState? get _dashNav => dashboardNavigatorKey.currentState;
  static BuildContext? get dashboardContext => dashboardNavigatorKey.currentContext;
  static String? get currentDashboardRoute => dashboardObserver.currentRoute;

  /// Push a named route on the dashboard's nested navigator.
  static Future<T?> pushDashboard<T>(String routeName, {Object? arguments}) {
    return _dashNav?.pushNamed<T>(routeName, arguments: arguments) ?? Future.value(null);
  }

  /// Replace the current dashboard route. No-op if already on [routeName].
  static Future<T?> pushDashboardReplacement<T, TO>(
    String routeName, {
    TO? result,
    Object? arguments,
  }) {
    if (routeName == currentDashboardRoute) return Future.value(null);
    return _dashNav?.pushReplacementNamed<T, TO>(
          routeName,
          result: result,
          arguments: arguments,
        ) ??
        Future.value(null);
  }

  /// Push dashboard route and clear all inner back-stack.
  static Future<T?> pushDashboardAndRemoveUntil<T>(
    String routeName, {
    Object? arguments,
  }) {
    return _dashNav?.pushNamedAndRemoveUntil<T>(
          routeName,
          (route) => false,
          arguments: arguments,
        ) ??
        Future.value(null);
  }

  /// Pop the current dashboard route.
  static void popDashboard<T>([T? result]) {
    if (_dashNav?.canPop() ?? false) _dashNav!.pop<T>(result);
  }

  // ─────────────────────────────────────────────
  // Dashboard argument helpers
  // ─────────────────────────────────────────────

  static dynamic get dashboardArguments => dashboardObserver.currentArgs;

  static T? getDashboardArgument<T>(String key) {
    final arg = Parser.toMap(dashboardArguments);
    if (arg == null) return null;
    final value = arg[key];
    if (value is T) return value;
    return null;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Dashboard Route Observer
// ─────────────────────────────────────────────────────────────────────────────

/// Tracks the currently visible route name and arguments inside the
/// dashboard's nested [Navigator] so [RouteHelper.currentDashboardRoute]
/// always reflects reality.
class DashboardRouteObserver extends RouteObserver<ModalRoute<void>> {
  String? currentRoute;
  dynamic currentArgs;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (route.settings.name != null) {
      currentRoute = route.settings.name;
      currentArgs = route.settings.arguments;
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute?.settings.name != null) {
      currentRoute = previousRoute!.settings.name;
      currentArgs = previousRoute.settings.arguments;
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute?.settings.name != null) {
      currentRoute = newRoute!.settings.name;
      currentArgs = newRoute.settings.arguments;
    }
  }
}
