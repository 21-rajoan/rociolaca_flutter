import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/data/all_category/category_all_api.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/model/category_all_model_data.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';


final class CategoryAllRx extends RxResponseInt<GetAllEchoValueModel> {
  final api = CategoryAllApi.instance;

  CategoryAllRx({required super.empty, required super.dataFetcher});


  Future<GetAllEchoValueModel?> getCategoryAllApi() async {
    try {
      GetAllEchoValueModel data = await api.categoryAllGetApi();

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
