import 'package:dio/dio.dart';
import 'package:expense_simplified/core/utils/logger.dart';

/// Logs all successful API responses.
class ResponseInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    Log.i(
      '✅ RESPONSE: [${response.statusCode}] ${response.requestOptions.uri}\n'
      'Data: ${response.data}',
    );
    super.onResponse(response, handler);
  }
}
