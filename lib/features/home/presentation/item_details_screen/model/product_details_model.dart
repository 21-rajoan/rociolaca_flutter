import 'dart:convert';

class ProductsDetailsModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  ProductsDetailsModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory ProductsDetailsModel.fromRawJson(String str) => ProductsDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductsDetailsModel.fromJson(Map<String, dynamic> json) => ProductsDetailsModel(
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
  int? id;
  String? sku;
  dynamic asin;
  dynamic gtin;
  dynamic mpn;
  String? title;
  dynamic brand;
  String? shortDescription;
  String? longDescriptionMd;
  int? categoryId;
  String? price;
  String? priceCurrency;
  dynamic msrp;
  dynamic retailerName;
  dynamic retailerCountry;
  dynamic affiliateNetwork;
  dynamic affiliateProgramId;
  dynamic affiliateBaseUrl;
  dynamic affiliateDeeplink;
  dynamic deeplinkParams;
  dynamic availability;
  dynamic condition;
  dynamic secondhandSource;
  dynamic reviewScore;
  dynamic reviewCount;
  dynamic badges;
  String? moderationStatus;
  String? sourceType;
  String? sourceRef;
  dynamic size;
  dynamic color;
  dynamic ageRange;
  dynamic dimensions;
  dynamic weight;
  String? notes;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? status;
  List<Image>? images;
  Category? category;
  List<ProductAttribute>? productAttributes;

  Data({
    this.id,
    this.sku,
    this.asin,
    this.gtin,
    this.mpn,
    this.title,
    this.brand,
    this.shortDescription,
    this.longDescriptionMd,
    this.categoryId,
    this.price,
    this.priceCurrency,
    this.msrp,
    this.retailerName,
    this.retailerCountry,
    this.affiliateNetwork,
    this.affiliateProgramId,
    this.affiliateBaseUrl,
    this.affiliateDeeplink,
    this.deeplinkParams,
    this.availability,
    this.condition,
    this.secondhandSource,
    this.reviewScore,
    this.reviewCount,
    this.badges,
    this.moderationStatus,
    this.sourceType,
    this.sourceRef,
    this.size,
    this.color,
    this.ageRange,
    this.dimensions,
    this.weight,
    this.notes,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.images,
    this.category,
    this.productAttributes,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    sku: json["sku"],
    asin: json["asin"],
    gtin: json["gtin"],
    mpn: json["mpn"],
    title: json["title"],
    brand: json["brand"],
    shortDescription: json["short_description"],
    longDescriptionMd: json["long_description_md"],
    categoryId: json["category_id"],
    price: json["price"],
    priceCurrency: json["price_currency"],
    msrp: json["msrp"],
    retailerName: json["retailer_name"],
    retailerCountry: json["retailer_country"],
    affiliateNetwork: json["affiliate_network"],
    affiliateProgramId: json["affiliate_program_id"],
    affiliateBaseUrl: json["affiliate_base_url"],
    affiliateDeeplink: json["affiliate_deeplink"],
    deeplinkParams: json["deeplink_params"],
    availability: json["availability"],
    condition: json["condition"],
    secondhandSource: json["secondhand_source"],
    reviewScore: json["review_score"],
    reviewCount: json["review_count"],
    badges: json["badges"],
    moderationStatus: json["moderation_status"],
    sourceType: json["source_type"],
    sourceRef: json["source_ref"],
    size: json["size"],
    color: json["color"],
    ageRange: json["age_range"],
    dimensions: json["dimensions"],
    weight: json["weight"],
    notes: json["notes"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    status: json["status"],
    images: json["images"] == null ? [] : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
    category: json["category"] == null ? null : Category.fromJson(json["category"]),
    productAttributes: json["product_attributes"] == null ? [] : List<ProductAttribute>.from(json["product_attributes"]!.map((x) => ProductAttribute.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "sku": sku,
    "asin": asin,
    "gtin": gtin,
    "mpn": mpn,
    "title": title,
    "brand": brand,
    "short_description": shortDescription,
    "long_description_md": longDescriptionMd,
    "category_id": categoryId,
    "price": price,
    "price_currency": priceCurrency,
    "msrp": msrp,
    "retailer_name": retailerName,
    "retailer_country": retailerCountry,
    "affiliate_network": affiliateNetwork,
    "affiliate_program_id": affiliateProgramId,
    "affiliate_base_url": affiliateBaseUrl,
    "affiliate_deeplink": affiliateDeeplink,
    "deeplink_params": deeplinkParams,
    "availability": availability,
    "condition": condition,
    "secondhand_source": secondhandSource,
    "review_score": reviewScore,
    "review_count": reviewCount,
    "badges": badges,
    "moderation_status": moderationStatus,
    "source_type": sourceType,
    "source_ref": sourceRef,
    "size": size,
    "color": color,
    "age_range": ageRange,
    "dimensions": dimensions,
    "weight": weight,
    "notes": notes,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "status": status,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
    "category": category?.toJson(),
    "product_attributes": productAttributes == null ? [] : List<dynamic>.from(productAttributes!.map((x) => x.toJson())),
  };
}

class Category {
  int? id;
  String? name;
  dynamic parentId;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? status;

  Category({
    this.id,
    this.name,
    this.parentId,
    this.createdAt,
    this.updatedAt,
    this.status,
  });

  factory Category.fromRawJson(String str) => Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"],
    parentId: json["parent_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "parent_id": parentId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "status": status,
  };
}

class Image {
  int? id;
  int? productId;
  String? imageUrl;
  int? isPrimary;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? type;

  Image({
    this.id,
    this.productId,
    this.imageUrl,
    this.isPrimary,
    this.createdAt,
    this.updatedAt,
    this.type,
  });

  factory Image.fromRawJson(String str) => Image.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Image.fromJson(Map<String, dynamic> json) => Image(
    id: json["id"],
    productId: json["product_id"],
    imageUrl: json["image_url"],
    isPrimary: json["is_primary"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_id": productId,
    "image_url": imageUrl,
    "is_primary": isPrimary,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "type": type,
  };
}

class ProductAttribute {
  int? id;
  int? productId;
  String? attributeName;
  String? attributeValue;
  DateTime? createdAt;
  DateTime? updatedAt;

  ProductAttribute({
    this.id,
    this.productId,
    this.attributeName,
    this.attributeValue,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductAttribute.fromRawJson(String str) => ProductAttribute.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductAttribute.fromJson(Map<String, dynamic> json) => ProductAttribute(
    id: json["id"],
    productId: json["product_id"],
    attributeName: json["attribute_name"],
    attributeValue: json["attribute_value"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_id": productId,
    "attribute_name": attributeName,
    "attribute_value": attributeValue,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
