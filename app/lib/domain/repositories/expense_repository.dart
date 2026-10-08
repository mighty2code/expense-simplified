import 'package:dartz/dartz.dart';
import 'package:expense_simplified/core/api/statuses/failure.dart';
import 'package:expense_simplified/data/models/remote/response/api_response.dart';
import 'package:expense_simplified/data/models/response/category_response.dart';
import 'package:expense_simplified/data/models/response/expense_response.dart';
import 'package:expense_simplified/data/models/request/category_request.dart';
import 'package:expense_simplified/data/models/request/expense_request.dart';

abstract class ExpenseRepository {
  Future<Either<Failure, ApiResponse<List<CategoryResponse>>>> getCategories();
  Future<Either<Failure, ApiResponse<CategoryResponse>>> createCategory(CategoryRequest request);

  Future<Either<Failure, ApiResponse<List<ExpenseResponse>>>> getExpenses();
  Future<Either<Failure, ApiResponse<ExpenseResponse>>> createExpense(ExpenseRequest request);
  Future<Either<Failure, ApiResponse<ExpenseResponse>>> updateExpense(String id, ExpenseRequest request);
  Future<Either<Failure, ApiResponse<void>>> deleteExpense(String id);
}
