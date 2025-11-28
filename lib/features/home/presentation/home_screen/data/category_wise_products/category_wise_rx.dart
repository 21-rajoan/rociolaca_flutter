import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/data/category_wise_products/category_wise_api.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import '../../model/category_wise_model.dart';


final class CategoryWiseRx extends RxResponseInt<CategoryWiseModel> {
  final api = CategoryWiseApi.instance;

  CategoryWiseRx({required super.empty, required super.dataFetcher});


  Future<CategoryWiseModel?> getCategoryWiseApi( dynamic id) async {
    try {
      CategoryWiseModel data = await api.categoryWiseGetApi(id: id);

      log("=========>>>>>>>>>>Show data: $data");
      return handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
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
