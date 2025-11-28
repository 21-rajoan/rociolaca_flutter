import 'dart:convert';

class CategoryWiseModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  CategoryWiseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory CategoryWiseModel.fromRawJson(String str) => CategoryWiseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CategoryWiseModel.fromJson(Map<String, dynamic> json) => CategoryWiseModel(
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
  int? currentPage;
  List<ProductDetailsModel>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  Data({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    currentPage: json["current_page"],
    data: json["data"] == null ? [] : List<ProductDetailsModel>.from(json["data"]!.map((x) => ProductDetailsModel.fromJson(x))),
    firstPageUrl: json["first_page_url"],
    from: json["from"],
    lastPage: json["last_page"],
    lastPageUrl: json["last_page_url"],
    links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
    nextPageUrl: json["next_page_url"],
    path: json["path"],
    perPage: json["per_page"],
    prevPageUrl: json["prev_page_url"],
    to: json["to"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "first_page_url": firstPageUrl,
    "from": from,
    "last_page": lastPage,
    "last_page_url": lastPageUrl,
    "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
    "next_page_url": nextPageUrl,
    "path": path,
    "per_page": perPage,
    "prev_page_url": prevPageUrl,
    "to": to,
    "total": total,
  };
}

class ProductDetailsModel {
  int? id;
  String? sku;
  String? asin;
  String? gtin;
  String? mpn;
  String? title;
  String? brand;
  String? shortDescription;
  String? longDescriptionMd;
  int? categoryId;
  String? price;
  String? priceCurrency;
  String? msrp;
  String? retailerName;
  String? retailerCountry;
  String? affiliateNetwork;
  String? affiliateProgramId;
  String? affiliateBaseUrl;
  String? affiliateDeeplink;
  String? deeplinkParams;
  String? availability;
  String? condition;
  String? secondhandSource;
  dynamic reviewScore;
  dynamic reviewCount;
  String? badges;
  String? moderationStatus;
  String? sourceType;
  String? sourceRef;
  String? size;
  String? color;
  String? ageRange;
  String? dimensions;
  String? weight;
  String? notes;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? status;
  List<Image>? images;
  List<ProductAttribute>? productAttributes;

  ProductDetailsModel({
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
    this.productAttributes,
  });

  factory ProductDetailsModel.fromRawJson(String str) => ProductDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) => ProductDetailsModel(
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
    "product_attributes": productAttributes == null ? [] : List<dynamic>.from(productAttributes!.map((x) => x.toJson())),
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

class Link {
  String? url;
  String? label;
  int? page;
  bool? active;

  Link({
    this.url,
    this.label,
    this.page,
    this.active,
  });

  factory Link.fromRawJson(String str) => Link.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Link.fromJson(Map<String, dynamic> json) => Link(
    url: json["url"],
    label: json["label"],
    page: json["page"],
    active: json["active"],
  );

  Map<String, dynamic> toJson() => {
    "url": url,
    "label": label,
    "page": page,
    "active": active,
  };
}
