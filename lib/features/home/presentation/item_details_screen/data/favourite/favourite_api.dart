import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/networks/dio/dio.dart';
import 'package:rociolaca_app_new/networks/endpoints.dart';

final class FavouriteItemApi {
  static final FavouriteItemApi _singleton = FavouriteItemApi._internal();
  factory FavouriteItemApi() => _singleton;
  FavouriteItemApi._internal();

  static FavouriteItemApi get instance => _singleton;

  Future<Map<String, dynamic>> addToFavourite({
    required dynamic productId,

  }) async {
    try {
      final Response response = await postHttp(Endpoints.favourites(), {
        'product_id': productId,

      });
      return response.data as Map<String, dynamic>;
    } catch (error) {
      rethrow;
    }
  }
}