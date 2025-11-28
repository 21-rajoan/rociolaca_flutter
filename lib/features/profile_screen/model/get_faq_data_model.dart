import 'dart:convert';

class GetFaqModel {
  bool? success;
  String? message;
  List<Datum>? data;
  int? code;

  GetFaqModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory GetFaqModel.fromRawJson(String str) => GetFaqModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetFaqModel.fromJson(Map<String, dynamic> json) => GetFaqModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class Datum {
  int? id;
  String? que;
  String? ans;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Datum({
    this.id,
    this.que,
    this.ans,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    que: json["que"],
    ans: json["ans"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "que": que,
    "ans": ans,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
