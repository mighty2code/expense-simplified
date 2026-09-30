class UserLoginRequest {
  final String usernameOrEmail;
  final String password;

  const UserLoginRequest({
    required this.usernameOrEmail,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    'usernameOrEmail': usernameOrEmail.trim(),
    'password': password,
  };
}
