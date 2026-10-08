class OtpVerifyRequest {
  final String email;
  final String otp;

  OtpVerifyRequest({required this.email, required this.otp});

  Map<String, dynamic> toJson() {
    return {"email": email, "otp": otp};
  }

  factory OtpVerifyRequest.fromJson(Map<String, dynamic> json) {
    return OtpVerifyRequest(email: json["email"] as String, otp: json["otp"] as String);
  }
}
