import 'dart:convert';

EmptyResponse emptyResponseFromJson(String str) => EmptyResponse.fromJson(json.decode(str));

String emptyResponseToJson(EmptyResponse data) => json.encode(data.toJson());

class EmptyResponse {
  final bool? success;
  final int? statusCode;

  EmptyResponse({this.success, this.statusCode});

  factory EmptyResponse.fromJson(Map<String, dynamic> json) => EmptyResponse(success: json["success"], statusCode: json["statusCode"]);

  Map<String, dynamic> toJson() => {"success": success, "statusCode": statusCode};
}
