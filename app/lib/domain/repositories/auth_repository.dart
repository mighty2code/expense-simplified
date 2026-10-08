import 'package:dartz/dartz.dart';
import 'package:expense_simplified/core/api/statuses/failure.dart';
import 'package:expense_simplified/data/models/remote/request/user_login_request.dart';
import 'package:expense_simplified/data/models/remote/request/user_register_request.dart';
import 'package:expense_simplified/data/models/remote/response/api_response.dart';
import 'package:expense_simplified/data/models/remote/response/user_response.dart';

/// Contract for Authentication repository operations.
abstract class AuthRepository {
  Future<Either<Failure, ApiResponse<UserResponse>>> login(UserLoginRequest request);
  Future<Either<Failure, ApiResponse<UserResponse>>> register(UserRegisterRequest request);
  Future<Either<Failure, ApiResponse<UserResponse>>> getProfile(String userId);
}
