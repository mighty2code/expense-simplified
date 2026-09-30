import 'package:dio/dio.dart';
import 'package:expense_simplified/core/constants/shared_pref_keys.dart';
import 'package:expense_simplified/core/utils/logger.dart';
import 'package:expense_simplified/data/datasources/local/shared_prefs.dart';

class Logging extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (SharedPrefs.getBool(SharedPrefKeys.isLoggedIn) ?? false) {
      final token = SharedPrefs.getString(SharedPrefKeys.token) ?? '';
      options.headers = {"Authorization": "Bearer $token"};
    }
    Log.i(
      "➡️ REQUEST: [${options.method}] ${options.uri}\n"
      "Headers: ${options.headers}\n"
      "Data: ${options.data}",
    );
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    Log.i(
      "✅ RESPONSE: [${response.statusCode}] ${response.requestOptions.uri}\n"
      "Data: ${response.data}",
    );
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    Log.e(
      "❌ ERROR: [${err.response?.statusCode}] ${err.requestOptions.uri}\n"
      "Message: ${err.message}\n"
      "Data: ${err.response?.data}",
    );
    super.onError(err, handler);
  }
}
