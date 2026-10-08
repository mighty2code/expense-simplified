import 'dart:convert';

CommonResponse commonResponseFromJson(String str) => CommonResponse.fromJson(json.decode(str));

String commonResponseToJson(CommonResponse data) => json.encode(data.toJson());

class CommonResponse {
  final bool? success;
  final String? message;
  final dynamic data;

  CommonResponse({this.success, this.message, this.data});

  factory CommonResponse.fromJson(Map<String, dynamic> json) =>
      CommonResponse(success: json["success"], message: json["message"], data: json["data"]);

  Map<String, dynamic> toJson() => {"success": success, "message": message, "data": data};

  @override
  String toString() {
    return toJson().toString();
  }
}
