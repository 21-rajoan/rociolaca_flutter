import 'dart:convert';

class GetAllEchoValueModel {
    bool? success;
    String? message;
    List<String>? data;
    int? code;

    GetAllEchoValueModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    factory GetAllEchoValueModel.fromRawJson(String str) => GetAllEchoValueModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GetAllEchoValueModel.fromJson(Map<String, dynamic> json) => GetAllEchoValueModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<String>.from(json["data"]!.map((x) => x)),
        code: json["code"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
        "code": code,
    };
}
