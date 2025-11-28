import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import 'favourite_api.dart';

final class FavouriteItemApiRx extends RxResponseInt<Map<String, dynamic>> {
  final FavouriteItemApi _api = FavouriteItemApi.instance;

  FavouriteItemApiRx({
    required super.empty,
    required super.dataFetcher,
  });

  ValueStream<Map<String, dynamic>> get getResponseData => dataFetcher.stream;

  Future<bool> addToFavourite({
    required dynamic productId,

  }) async {
    try {
      final Map<String, dynamic> result = await _api.addToFavourite(
        productId: productId,

      );

      handleSuccessWithReturn(result);
      return true;
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  void handleSuccessWithReturn(Map<String, dynamic> data) {
    dataFetcher.sink.add(data);
  }

  @override
  Future<bool> handleErrorWithReturn(dynamic error) async {
    String message = "Failed to add to favourites";

    if (error is DioException) {
      if (error.response != null) {
        final responseData = error.response!.data;

        if (responseData is Map<String, dynamic>) {
          message = responseData["message"] ?? message;
        } else if (responseData is String) {
          message = responseData;
        }
      } else {
        message = "No internet connection or server unreachable";
      }
    }

    ToastUtil.showShortToast(message);
    log("FavouriteItemApiRx Error: $error");

    dataFetcher.sink.addError(error);
    return false;
  }
}