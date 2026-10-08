class UserRegisterRequest {
  final String name;
  final String username;
  final String email;
  final String password;

  const UserRegisterRequest({
    required this.name,
    required this.username,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    'name': name.trim(),
    'username': username.trim(),
    'email': email.trim(),
    'password': password,
  };
}
