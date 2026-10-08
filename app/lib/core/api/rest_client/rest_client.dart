// ignore_for_file: constant_identifier_names
import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:expense_simplified/core/api/interceptors/request_interceptor.dart';
import 'package:expense_simplified/core/api/interceptors/response_interceptor.dart';
import 'package:expense_simplified/core/api/interceptors/error_interceptor.dart';
import 'package:expense_simplified/core/api/statuses/failure.dart';
import 'package:expense_simplified/core/widgets/app_loader.dart';

/// Enum for HTTP methods
enum HttpMethod { GET, POST, PUT, DELETE, PATCH }

/// Enum for custom API error types
enum ApiErrorType {
  badRequest, // 400
  unauthorized, // 401
  forbidden, // 403
  notFound, // 404
  internalServerError, // 500
  unknown, // Anything else
  network, // Dio/connection errors
}

/// Custom API Exception
class ApiException implements Exception {
  final ApiErrorType type;
  final String message;
  final int? statusCode;

  ApiException({required this.type, required this.message, this.statusCode});

  @override
  String toString() => 'ApiException($statusCode): $message';
}

/// RestClient â€” Dio wrapper with typed GET / POST / PUT / PATCH / DELETE.
/// Each request returns [Either<Failure, T>] â€” no exceptions leak to callers.
class RestClient {
  final Dio _dio;
  final void Function()? onUnauthorized;

  RestClient({String? baseUrl, this.onUnauthorized})
    : _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl ?? '',
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 15),
        ),
      ) {
    _dio.interceptors.addAll([
      RequestInterceptor(), // token + header injection + request logging
      ResponseInterceptor(), // response logging
      ErrorInterceptor(), // error logging
    ]);
  }

  /// Wrapper to handle errors safely
  Future<Either<Failure, T>> _safeApiCall<T>(
    Future<Response> Function() request, {
    required T Function(Map<String, dynamic> json) fromJson,
    bool showLoader = false,
  }) async {
    try {
      if (showLoader) AppLoadingController.start();
      final response = await request();
      var data = response.data;

      // Handle 204 (No Content) or null body
      if (data == null || (data is String && data.isEmpty)) {
        data = {'success': true, 'statusCode': response.statusCode};
      }

      if (showLoader) AppLoadingController.stop();

      Map<String, dynamic> jsonMap;
      if (data is String) {
        jsonMap = jsonDecode(data) as Map<String, dynamic>;
      } else {
        jsonMap = data as Map<String, dynamic>;
      }

      return Right(fromJson(jsonMap));
    } on DioException catch (e) {
      if (showLoader) AppLoadingController.stop();
      final error = _handleDioError(e);
      return Left(
        Failure(
          message: e.response?.data is Map && e.response?.data['message'] != null
              ? e.response?.data['message']
              : error.message,
          type: error.type,
        ),
      );
    } catch (e) {
      if (showLoader) AppLoadingController.stop();
      return Left(Failure(message: e.toString(), type: ApiErrorType.unknown));
    }
  }

  /// Convert DioException to ApiException
  ApiException _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return ApiException(type: ApiErrorType.network, message: 'Network error occurred');
    }

    final statusCode = e.response?.statusCode ?? 0;
    if (statusCode == 401) {
      onUnauthorized?.call();
    }

    return switch (statusCode) {
      400 => ApiException(type: ApiErrorType.badRequest, message: 'Bad request', statusCode: 400),
      401 => ApiException(type: ApiErrorType.unauthorized, message: 'Unauthorized', statusCode: 401),
      403 => ApiException(type: ApiErrorType.forbidden, message: 'Forbidden', statusCode: 403),
      404 => ApiException(type: ApiErrorType.notFound, message: 'Not Found', statusCode: 404),
      500 => ApiException(
        type: ApiErrorType.internalServerError,
        message: 'Internal Server Error',
        statusCode: 500,
      ),
      _ => ApiException(
        type: ApiErrorType.unknown,
        message: e.message ?? 'Unknown Error',
        statusCode: statusCode,
      ),
    };
  }

  /// GET request
  Future<Either<Failure, T>> get<T>(
    String url, {
    Map<String, dynamic>? queryParameters,
    required T Function(Map<String, dynamic> json) fromJson,
    bool showLoader = false,
  }) {
    return _safeApiCall<T>(
      () => _dio.get(url, queryParameters: queryParameters),
      fromJson: fromJson,
      showLoader: showLoader,
    );
  }

  /// POST request
  Future<Either<Failure, T>> post<T>(
    String url, {
    dynamic data,
    required T Function(Map<String, dynamic> json) fromJson,
    bool showLoader = false,
  }) {
    return _safeApiCall<T>(
      () => _dio.post(url, data: data),
      fromJson: fromJson,
      showLoader: showLoader,
    );
  }

  /// PUT request
  Future<Either<Failure, T>> put<T>(
    String url, {
    dynamic data,
    required T Function(Map<String, dynamic> json) fromJson,
    bool showLoader = false,
  }) {
    return _safeApiCall<T>(
      () => _dio.put(url, data: data),
      fromJson: fromJson,
      showLoader: showLoader,
    );
  }

  /// PATCH request
  Future<Either<Failure, T>> patch<T>(
    String url, {
    dynamic data,
    required T Function(Map<String, dynamic> json) fromJson,
    bool showLoader = false,
  }) {
    return _safeApiCall<T>(
      () => _dio.patch(url, data: data),
      fromJson: fromJson,
      showLoader: showLoader,
    );
  }

  /// DELETE request
  Future<Either<Failure, T>> delete<T>(
    String url, {
    dynamic data,
    required T Function(Map<String, dynamic> json) fromJson,
    bool showLoader = false,
  }) {
    return _safeApiCall<T>(
      () => _dio.delete(url, data: data),
      fromJson: fromJson,
      showLoader: showLoader,
    );
  }
}
