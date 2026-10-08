import 'package:dartz/dartz.dart';
import 'package:expense_simplified/core/api/api_client.dart';
import 'package:expense_simplified/core/api/api_constants.dart';
import 'package:expense_simplified/core/api/rest_client/rest_client.dart';
import 'package:expense_simplified/core/api/statuses/failure.dart';
import 'package:expense_simplified/data/models/remote/response/api_response.dart';
import 'package:expense_simplified/data/models/request/category_request.dart';
import 'package:expense_simplified/data/models/request/expense_request.dart';
import 'package:expense_simplified/data/models/response/category_response.dart';
import 'package:expense_simplified/data/models/response/expense_response.dart';
import 'package:expense_simplified/domain/repositories/expense_repository.dart';

/// Implementation of [ExpenseRepository] communicating with the Spring Boot backend.
class ExpenseRepositoryImpl implements ExpenseRepository {
  final RestClient _restClient;

  ExpenseRepositoryImpl({RestClient? restClient})
      : _restClient = restClient ?? ApiClient.instance;

  // ── Categories ────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, ApiResponse<List<CategoryResponse>>>> getCategories() {
    return _restClient.get<ApiResponse<List<CategoryResponse>>>(
      ApiConstants.categories,
      fromJson: (json) => ApiResponse.fromJson(
        json,
        (data) => (data as List)
            .map((e) => CategoryResponse.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<CategoryResponse>>> createCategory(CategoryRequest request) {
    return _restClient.post<ApiResponse<CategoryResponse>>(
      ApiConstants.categories,
      data: request.toJson(),
      fromJson: (json) => ApiResponse.fromJson(
        json,
        (data) => CategoryResponse.fromJson(data as Map<String, dynamic>),
      ),
      showLoader: true,
    );
  }

  // ── Expenses ──────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, ApiResponse<List<ExpenseResponse>>>> getExpenses() {
    return _restClient.get<ApiResponse<List<ExpenseResponse>>>(
      ApiConstants.expenses,
      fromJson: (json) => ApiResponse.fromJson(
        json,
        (data) => (data as List)
            .map((e) => ExpenseResponse.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<ExpenseResponse>>> createExpense(ExpenseRequest request) {
    return _restClient.post<ApiResponse<ExpenseResponse>>(
      ApiConstants.expenses,
      data: request.toJson(),
      fromJson: (json) => ApiResponse.fromJson(
        json,
        (data) => ExpenseResponse.fromJson(data as Map<String, dynamic>),
      ),
      showLoader: true,
    );
  }

  @override
  Future<Either<Failure, ApiResponse<ExpenseResponse>>> updateExpense(String id, ExpenseRequest request) {
    return _restClient.put<ApiResponse<ExpenseResponse>>(
      '${ApiConstants.expenses}/$id',
      data: request.toJson(),
      fromJson: (json) => ApiResponse.fromJson(
        json,
        (data) => ExpenseResponse.fromJson(data as Map<String, dynamic>),
      ),
      showLoader: true,
    );
  }

  @override
  Future<Either<Failure, ApiResponse<void>>> deleteExpense(String id) {
    return _restClient.delete<ApiResponse<void>>(
      '${ApiConstants.expenses}/$id',
      fromJson: (json) => ApiResponse.fromJson(json, (_) {}),
      showLoader: true,
    );
  }
}
