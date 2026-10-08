import 'package:dartz/dartz.dart';
import 'package:expense_simplified/core/api/api_client.dart';
import 'package:expense_simplified/core/api/api_constants.dart';
import 'package:expense_simplified/core/api/rest_client/rest_client.dart';
import 'package:expense_simplified/core/api/statuses/failure.dart';
import 'package:expense_simplified/data/models/remote/request/user_login_request.dart';
import 'package:expense_simplified/data/models/remote/request/user_register_request.dart';
import 'package:expense_simplified/data/models/remote/response/api_response.dart';
import 'package:expense_simplified/data/models/remote/response/user_response.dart';
import 'package:expense_simplified/domain/repositories/auth_repository.dart';

/// Implementation of [AuthRepository] communicating with the Spring Boot backend.
class AuthRepositoryImpl implements AuthRepository {
  final RestClient _restClient;

  AuthRepositoryImpl({RestClient? restClient})
      : _restClient = restClient ?? ApiClient.instance;

  @override
  Future<Either<Failure, ApiResponse<UserResponse>>> login(UserLoginRequest request) {
    return _restClient.post<ApiResponse<UserResponse>>(
      ApiConstants.login,
      data: request.toJson(),
      fromJson: (json) => ApiResponse.fromJson(
        json,
        (data) => UserResponse.fromJson(data as Map<String, dynamic>),
      ),
      showLoader: true,
    );
  }

  @override
  Future<Either<Failure, ApiResponse<UserResponse>>> register(UserRegisterRequest request) {
    return _restClient.post<ApiResponse<UserResponse>>(
      ApiConstants.register,
      data: request.toJson(),
      fromJson: (json) => ApiResponse.fromJson(
        json,
        (data) => UserResponse.fromJson(data as Map<String, dynamic>),
      ),
      showLoader: true,
    );
  }

  @override
  Future<Either<Failure, ApiResponse<UserResponse>>> getProfile(String userId) {
    return _restClient.get<ApiResponse<UserResponse>>(
      ApiConstants.getProfile(userId),
      fromJson: (json) => ApiResponse.fromJson(
        json,
        (data) => UserResponse.fromJson(data as Map<String, dynamic>),
      ),
    );
  }
}
