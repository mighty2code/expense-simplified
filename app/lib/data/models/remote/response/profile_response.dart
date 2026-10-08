import 'dart:convert';

import 'package:expense_simplified/core/utils/parser.dart';

ProfileResponse profileResponseFromJson(String str) => ProfileResponse.fromJson(json.decode(str));

String profileResponseToJson(ProfileResponse data) => json.encode(data.toJson());

class ProfileResponse {
  final bool? success;
  final String? message;
  final ProfileData? data;

  ProfileResponse({this.success, this.message, this.data});

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      ProfileResponse(success: json["success"], message: json["message"], data: json["data"] == null ? null : ProfileData.fromJson(json["data"]));

  Map<String, dynamic> toJson() => {"success": success, "message": message, "data": data?.toJson()};
}

class ProfileData {
  final String? id;
  final String? name;
  final String? email;
  final String? profilePic;
  final String? gender;
  final String? dob;
  final double? weight;
  final double? height;

  ProfileData({this.id, this.name, this.email, this.profilePic, this.gender, this.dob, this.weight, this.height});

  factory ProfileData.fromJson(Map<String, dynamic> json) => ProfileData(
    id: json["_id"],
    name: json["name"],
    email: json["email"],
    profilePic: json["profilePic"],
    gender: json["gender"],
    dob: json["dob"],
    weight: Parser.toDouble(json["weight"]),
    height: Parser.toDouble(json["height"]),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "email": email,
    "profilePic": profilePic,
    "gender": gender,
    "dob": dob,
    "weight": weight,
    "height": height,
  };
}
