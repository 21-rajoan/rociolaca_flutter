import 'dart:convert';

class GetGuidesDataModel {
  bool? success;
  String? message;
  List<dynamic>? data;
  int? code;

  GetGuidesDataModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory GetGuidesDataModel.fromRawJson(String str) => GetGuidesDataModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetGuidesDataModel.fromJson(Map<String, dynamic> json) => GetGuidesDataModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<dynamic>.from(json["data"]!.map((x) => x)),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
    "code": code,
  };
}
