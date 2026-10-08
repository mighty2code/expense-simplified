enum AuthRequestType { login, register }

class AuthRequest {
  final String email;
  final String password;
  final String? name;
  final String? confirmPassword;
  final AuthRequestType type;

  AuthRequest({
    required this.email,
    required this.password,
    this.name,
    this.confirmPassword,
    this.type = AuthRequestType.login,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      if (name != null) 'name': name,
      if (confirmPassword != null) 'confirmPassword': confirmPassword,
    };
  }

  factory AuthRequest.fromJson(Map<String, dynamic> json) {
    return AuthRequest(
      email: json['email'],
      password: json['password'],
      name: json['name'],
      confirmPassword: json['confirmPassword'],
    );
  }
}
