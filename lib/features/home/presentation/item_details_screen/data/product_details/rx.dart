import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/home/presentation/item_details_screen/data/product_details/api.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import '../../model/product_details_model.dart';

final class ProductDetailsRx extends RxResponseInt<ProductsDetailsModel> {
  final api = ProductDetailsApi.instance;

  ProductDetailsRx({required super.empty, required super.dataFetcher});


  Future<ProductsDetailsModel?> productDetailsGetApi( dynamic id) async {
    try {
      ProductsDetailsModel data = await api.productDetailsGetApi(id: id);

      log("=========>>>>>>>>>>Show data: $data");
      return handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  /// clearer alias
  Future<ProductsDetailsModel?> getProductDetails(dynamic id) => productDetailsGetApi(id);

  @override
  handleSuccessWithReturn(ProductsDetailsModel data) {
    dataFetcher.sink.add(data);
    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else if(error.response!.statusCode == 401) {
      }
      else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return null;
  }
}
