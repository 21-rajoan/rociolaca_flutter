class RegistryFolderCreateModel {
  RegistryFolderCreateModel({
    required this.success,
    required this.message,
    required this.data,
    required this.code,
  });

  final bool? success;
  final String? message;
  final Data? data;
  final int? code;

  factory RegistryFolderCreateModel.fromJson(Map<String, dynamic> json){
    return RegistryFolderCreateModel(
      success: json["success"],
      message: json["message"],
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
      code: json["code"],
    );
  }

}

class Data {
  Data({
    required this.name,
    required this.slug,
    required this.registryId,
    required this.id,
  });

  final String? name;
  final String? slug;
  final int? registryId;
  final int? id;

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      name: json["name"],
      slug: json["slug"],
      registryId: json["registry_id"],
      id: json["id"],
    );
  }

}
