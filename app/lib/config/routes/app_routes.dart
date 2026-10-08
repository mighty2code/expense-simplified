/// Application route name constants.
/// Use these everywhere instead of raw strings.
abstract class AppRoutes {
  // ── Auth ───────────────────────────────────────────────
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot_password';
  static const resetPassword = '/reset_password';
  static const otpVerification = '/otp_verification';

  // ── Main Shell ─────────────────────────────────────────
  static const dashboard = '/dashboard';

  // ── Dashboard Tabs (inner navigator) ──────────────────
  static const home = '/home';
  static const transactions = '/transactions';
  static const analytics = '/analytics';
  static const budget = '/budget';
  static const profile = '/profile';
}
