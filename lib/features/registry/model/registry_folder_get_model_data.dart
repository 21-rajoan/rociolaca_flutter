class RegistryFolderGetModelData {
  RegistryFolderGetModelData({
     this.success,
     this.message,
     this.data,
     this.code,
  });

  final bool? success;
  final String? message;
  final Data? data;
  final int? code;

  factory RegistryFolderGetModelData.fromJson(Map<String, dynamic> json){
    return RegistryFolderGetModelData(
      success: json["success"],
      message: json["message"],
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
      code: json["code"],
    );
  }

}

class Data {
  Data({
    required this.folderCount,
    required this.productCount,
    required this.registry,
    required this.url,
  });

  final int? folderCount;
  final int? productCount;
  final Registry? registry;
  final String? url;

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      folderCount: json["folder_count"],
      productCount: json["product_count"],
      registry: json["registry"] == null ? null : Registry.fromJson(json["registry"]),
      url: json["url"],
    );
  }

}

class Registry {
  Registry({
    required this.id,
    required this.name,
    required this.slug,
    required this.birthdate,
    required this.folderCount,
    required this.avatarUrl,
    required this.timeFormatted,
    required this.folder,
  });

  final int? id;
  final String? name;
  final String? slug;
  final DateTime? birthdate;
  final int? folderCount;
  final String? avatarUrl;
  final String? timeFormatted;
  final List<Folder> folder;

  factory Registry.fromJson(Map<String, dynamic> json){
    return Registry(
      id: json["id"],
      name: json["name"],
      slug: json["slug"],
      birthdate: DateTime.tryParse(json["birthdate"] ?? ""),
      folderCount: json["folder_count"],
      avatarUrl: json["avatar_url"],
      timeFormatted: json["time_formatted"],
      folder: json["folder"] == null ? [] : List<Folder>.from(json["folder"]!.map((x) => Folder.fromJson(x))),
    );
  }

}

class Folder {
  Folder({
    required this.id,
    required this.registryId,
    required this.name,
    required this.slug,
  });

  final int? id;
  final int? registryId;
  final String? name;
  final String? slug;

  factory Folder.fromJson(Map<String, dynamic> json){
    return Folder(
      id: json["id"],
      registryId: json["registry_id"],
      name: json["name"],
      slug: json["slug"],
    );
  }

}
