import 'dart:convert';

class GetAllDataModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  GetAllDataModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory GetAllDataModel.fromRawJson(String str) => GetAllDataModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetAllDataModel.fromJson(Map<String, dynamic> json) => GetAllDataModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
    "code": code,
  };
}

class Data {
  User? user;

  Data({
    this.user,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    user: json["user"] == null ? null : User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
  };
}

class User {
  int? id;
  String? name;
  String? email;
  DateTime? birthday;
  String? gender;
  String? otp;
  DateTime? otpCreatedAt;
  DateTime? emailVerifiedAt;
  String? status;
  String? avatarUrl;

  User({
    this.id,
    this.name,
    this.email,
    this.birthday,
    this.gender,
    this.otp,
    this.otpCreatedAt,
    this.emailVerifiedAt,
    this.status,
    this.avatarUrl,
  });

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    birthday: json["birthday"] == null ? null : DateTime.parse(json["birthday"]),
    gender: json["gender"],
    otp: json["otp"],
    otpCreatedAt: json["otp_created_at"] == null ? null : DateTime.parse(json["otp_created_at"]),
    emailVerifiedAt: json["email_verified_at"] == null ? null : DateTime.parse(json["email_verified_at"]),
    status: json["status"],
    avatarUrl: json["avatar_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "birthday": "${birthday!.year.toString().padLeft(4, '0')}-${birthday!.month.toString().padLeft(2, '0')}-${birthday!.day.toString().padLeft(2, '0')}",
    "gender": gender,
    "otp": otp,
    "otp_created_at": otpCreatedAt?.toIso8601String(),
    "email_verified_at": emailVerifiedAt?.toIso8601String(),
    "status": status,
    "avatar_url": avatarUrl,
  };
}
