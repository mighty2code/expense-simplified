import 'package:expense_simplified/config/environment/env.dart';

class ApiConstants {
  static String get baseUrl => Env.current.baseUrl;

  // ── Auth & Users (Spring Boot UserController) ─────────────
  static String get login => '$baseUrl/api/users/login';
  static String get register => '$baseUrl/api/users/register';
  static String getProfile(String id) => '$baseUrl/api/users/get-profile/$id';
}
