import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_simplified/core/constants/shared_pref_keys.dart';
import 'package:expense_simplified/core/utils/toast_utils.dart';
import 'package:expense_simplified/data/datasources/local/shared_prefs.dart';
import 'package:expense_simplified/data/models/remote/request/user_login_request.dart';
import 'package:expense_simplified/data/models/remote/request/user_register_request.dart';
import 'package:expense_simplified/data/models/remote/response/user_response.dart';
import 'package:expense_simplified/domain/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

export 'auth_event.dart';
export 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;

  AuthBloc(this._authRepository)
      : super(const AuthInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<RegisterSubmitted>(_onRegisterSubmitted);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginSubmitted(LoginSubmitted event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final request = UserLoginRequest(usernameOrEmail: event.usernameOrEmail, password: event.password);

    final result = await _authRepository.login(request);

    await result.fold(
      (failure) async {
        ToastUtils.showToast(failure.message, isError: true);
        emit(AuthFailure(error: failure.message));
      },
      (response) async {
        final user = response.data ?? const UserResponse();
        if (user.token != null) {
          await SharedPrefs.setString(SharedPrefKeys.token, user.token!);
          await SharedPrefs.setBool(SharedPrefKeys.isLoggedIn, true);
        }
        if (user.name != null) {
          await SharedPrefs.setString(SharedPrefKeys.name, user.name!);
        }

        ToastUtils.showToast(response.message);
        emit(AuthSuccess(user: user, message: response.message));
      },
    );
  }

  Future<void> _onRegisterSubmitted(RegisterSubmitted event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final request = UserRegisterRequest(
      name: event.name,
      username: event.username,
      email: event.email,
      password: event.password,
    );

    final result = await _authRepository.register(request);

    await result.fold(
      (failure) async {
        ToastUtils.showToast(failure.message, isError: true);
        emit(AuthFailure(error: failure.message));
      },
      (response) async {
        final user = response.data ?? const UserResponse();
        if (user.token != null) {
          await SharedPrefs.setString(SharedPrefKeys.token, user.token!);
          await SharedPrefs.setBool(SharedPrefKeys.isLoggedIn, true);
        }
        if (user.name != null) {
          await SharedPrefs.setString(SharedPrefKeys.name, user.name!);
        }

        ToastUtils.showToast(response.message);
        emit(AuthSuccess(user: user, message: response.message));
      },
    );
  }

  Future<void> _onLogoutRequested(LogoutRequested event, Emitter<AuthState> emit) async {
    await SharedPrefs.remove(SharedPrefKeys.token);
    await SharedPrefs.setBool(SharedPrefKeys.isLoggedIn, false);
    ToastUtils.showToast('Logged out successfully');
    emit(const AuthInitial());
  }
}
