class ResetPasswordRequest {
  final String email;
  final String newPassword;
  final String otp;

  ResetPasswordRequest({required this.email, required this.newPassword, required this.otp});

  Map<String, dynamic> toJson() {
    return {'email': email, 'newPassword': newPassword, 'otp': otp};
  }

  factory ResetPasswordRequest.fromJson(Map<String, dynamic> json) {
    return ResetPasswordRequest(email: json['email'] as String, newPassword: json['newPassword'] as String, otp: json['otp'] as String);
  }
}
