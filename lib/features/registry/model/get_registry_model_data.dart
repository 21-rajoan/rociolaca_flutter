import 'dart:convert';

class GetRegistryModel {
  bool? success;
  String? message;
  List<Datum>? data;
  int? code;

  GetRegistryModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory GetRegistryModel.fromRawJson(String str) => GetRegistryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetRegistryModel.fromJson(Map<String, dynamic> json) => GetRegistryModel(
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
  String? name;
  String? slug;
  DateTime? birthdate;
  String? avatarUrl;
  String? timeFormatted;

  Datum({
    this.id,
    this.name,
    this.slug,
    this.birthdate,
    this.avatarUrl,
    this.timeFormatted,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    birthdate: json["birthdate"] == null ? null : DateTime.parse(json["birthdate"]),
    avatarUrl: json["avatar_url"],
    timeFormatted: json["time_formatted"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "birthdate": "${birthdate!.year.toString().padLeft(4, '0')}-${birthdate!.month.toString().padLeft(2, '0')}-${birthdate!.day.toString().padLeft(2, '0')}",
    "avatar_url": avatarUrl,
    "time_formatted": timeFormatted,
  };
}
