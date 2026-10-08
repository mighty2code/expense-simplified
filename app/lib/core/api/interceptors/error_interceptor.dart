import 'package:dio/dio.dart';
import 'package:expense_simplified/core/utils/logger.dart';

/// Logs all API errors with full context.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    Log.e(
      '❌ ERROR: [${err.response?.statusCode}] ${err.requestOptions.uri}\n'
      'Type: ${err.type}\n'
      'Message: ${err.message}\n'
      'Data: ${err.response?.data}',
    );
    super.onError(err, handler);
  }
}
