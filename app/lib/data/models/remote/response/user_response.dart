import 'package:expense_simplified/core/utils/parser.dart';

class UserResponse {
  final String? id;
  final String? name;
  final String? username;
  final String? email;
  final String? token;
  final bool enabled;

  const UserResponse({
    this.id,
    this.name,
    this.username,
    this.email,
    this.token,
    this.enabled = true,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      id: Parser.toStr(json['id']),
      name: Parser.toStr(json['name']),
      username: Parser.toStr(json['username']),
      email: Parser.toStr(json['email']),
      token: Parser.toStr(json['token']),
      enabled: Parser.toBool(json['enabled']) ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'username': username,
    'email': email,
    'token': token,
    'enabled': enabled,
  };
}
