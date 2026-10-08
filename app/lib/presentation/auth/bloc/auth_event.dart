import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginSubmitted extends AuthEvent {
  final String usernameOrEmail;
  final String password;

  const LoginSubmitted({
    required this.usernameOrEmail,
    required this.password,
  });

  @override
  List<Object?> get props => [usernameOrEmail, password];
}

class RegisterSubmitted extends AuthEvent {
  final String name;
  final String username;
  final String email;
  final String password;

  const RegisterSubmitted({
    required this.name,
    required this.username,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [name, username, email, password];
}

class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}
