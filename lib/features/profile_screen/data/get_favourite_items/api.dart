import 'package:dio/dio.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../model/get_favourite_items.dart';
import '/networks/endpoints.dart';

class GetFavouriteItemsApi {
  GetFavouriteItemsApi._(); // private constructor
  static final GetFavouriteItemsApi instance = GetFavouriteItemsApi._();

  Future<GetFavouriteItemsModel> getFavouriteItems() async {
    try {
      Response response = await getHttp(Endpoints.favourites());

      if (response.statusCode == 200) {
        return GetFavouriteItemsModel.fromJson(response.data);
      } else {
        throw Exception(response.data["message"] ?? "Failed to load favourites");
      }
    } catch (e) {
      rethrow;
    }
  }
}