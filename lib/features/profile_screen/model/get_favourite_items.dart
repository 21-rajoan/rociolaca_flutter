import 'dart:convert';

class GetFavouriteItemsModel {
  bool? success;
  String? message;
  List<Datum>? data;
  int? code;

  GetFavouriteItemsModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory GetFavouriteItemsModel.fromRawJson(String str) => GetFavouriteItemsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetFavouriteItemsModel.fromJson(Map<String, dynamic> json) => GetFavouriteItemsModel(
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
  int? userId;
  int? productId;
  DateTime? createdAt;
  DateTime? updatedAt;
  Product? product;

  Datum({
    this.id,
    this.userId,
    this.productId,
    this.createdAt,
    this.updatedAt,
    this.product,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    userId: json["user_id"],
    productId: json["product_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    product: json["product"] == null ? null : Product.fromJson(json["product"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "product_id": productId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "product": product?.toJson(),
  };
}

class Product {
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
  String? imageUrl;
  List<FavImage>? images;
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
  String? reviewScore;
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

  Product({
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
    this.imageUrl,
    this.images,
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
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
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
    // parse images and imageUrl if provided by API
    imageUrl: (() {
      final imgs = json["images"] as List<dynamic>?;
      if (imgs == null || imgs.isEmpty) return json["image_url"] as String?;
      final primary = imgs.cast<Map<String, dynamic>>().firstWhere(
            (img) => img["is_primary"] == 1,
        orElse: () => imgs.first as Map<String, dynamic>,
      );
      return primary["image_url"] as String?;
    })(),
    images: json["images"] == null
        ? []
        : List<FavImage>.from(
            (json["images"] as List).map((x) => FavImage.fromJson(x as Map<String, dynamic>)),
          ),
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
    "image_url": imageUrl,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
  };
}

class FavImage {
  int? id;
  String? imageUrl;
  int? isPrimary;

  FavImage({this.id, this.imageUrl, this.isPrimary});

  factory FavImage.fromJson(Map<String, dynamic> json) => FavImage(
        id: json["id"],
        imageUrl: json["image_url"],
        isPrimary: json["is_primary"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "image_url": imageUrl,
        "is_primary": isPrimary,
      };
}
