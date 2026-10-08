import 'package:expense_simplified/core/utils/parser.dart';

/// Generic API response envelope matching Spring Boot `ApiResponse<T>`.
class ApiResponse<T> {
  final String message;
  final int statusCode;
  final T? data;

  const ApiResponse({
    required this.message,
    required this.statusCode,
    this.data,
  });

  bool get isSuccess => statusCode >= 200 && statusCode < 300;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic data)? fromJsonT,
  ) {
    return ApiResponse<T>(
      message: Parser.toStr(json['message']) ?? '',
      statusCode: Parser.toInt(json['statusCode']) ?? 200,
      data: json['data'] != null && fromJsonT != null ? fromJsonT(json['data']) : null,
    );
  }
}
