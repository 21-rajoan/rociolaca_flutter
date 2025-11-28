import 'dart:developer';
import 'package:dio/dio.dart';
import '../../../../../../networks/rx_base.dart';
import '../../model/get_favourite_items.dart';
import 'api.dart';


class GetFavouriteItemsRx extends RxResponseInt<GetFavouriteItemsModel> {
  final api = GetFavouriteItemsApi.instance;

  GetFavouriteItemsRx({
    required super.empty,
    required super.dataFetcher,
  });

  Future<void> fetchFavouriteItems() async {
    try {
      final data = await api.getFavouriteItems();
      log("Favourite Data Received: ${data.data?.length} items");
      handleSuccessWithReturn(data);
    } catch (error) {
      handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(error) {
    log("Favourite API Error: $error");
    if (error is DioException) {
      final msg = error.response?.data["message"] ?? "Something went wrong";
      // ToastUtil.showShortToast(msg); // uncomment if needed
    }
    dataFetcher.sink.addError(error);
  }
}