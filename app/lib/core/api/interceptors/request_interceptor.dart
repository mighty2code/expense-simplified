import 'package:dio/dio.dart';
import 'package:expense_simplified/core/constants/shared_pref_keys.dart';
import 'package:expense_simplified/data/datasources/local/shared_prefs.dart';
import 'package:expense_simplified/core/utils/logger.dart';

/// Injects Authorization token and logs outgoing requests.
class RequestInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Inject Bearer token if user is logged in
    final isLoggedIn = SharedPrefs.getBool(SharedPrefKeys.isLoggedIn) ?? false;
    if (isLoggedIn) {
      final token = SharedPrefs.getString(SharedPrefKeys.token) ?? '';
      options.headers['Authorization'] = 'Bearer $token';
    }

    // Always set Content-Type
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';

    Log.i(
      '➡️ REQUEST: [${options.method}] ${options.uri}\n'
      'Headers: ${options.headers}\n'
      'Data: ${options.data}',
    );

    super.onRequest(options, handler);
  }
}
