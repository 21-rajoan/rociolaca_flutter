import 'dart:convert';

class GetAllEchoValueModel {
  bool? success;
  String? message;
  List<Datum>? data;
  int? code;

  GetAllEchoValueModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  ///>>>>>>>>>>>>>>>>>>>>>> new commit here >>>>>>>>>>>>>>>>>>>>>>>>>>>

  factory GetAllEchoValueModel.fromRawJson(String str) => GetAllEchoValueModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetAllEchoValueModel.fromJson(Map<String, dynamic> json) => GetAllEchoValueModel(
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
  int? parentId;
  DateTime? createdAt;
  DateTime? updatedAt;
  Status? status;
  List<Datum>? children;

  Datum({
    this.id,
    this.name,
    this.parentId,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.children,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    name: json["name"],
    parentId: json["parent_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    status: statusValues.map[json["status"]]!,
    children: json["children"] == null ? [] : List<Datum>.from(json["children"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "parent_id": parentId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "status": statusValues.reverse[status],
    "children": children == null ? [] : List<dynamic>.from(children!.map((x) => x.toJson())),
  };
}

enum Status {
  ACTIVE
}

final statusValues = EnumValues({
  "active": Status.ACTIVE
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
