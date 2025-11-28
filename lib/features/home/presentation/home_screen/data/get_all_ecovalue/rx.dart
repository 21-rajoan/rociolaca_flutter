import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/data/get_all_ecovalue/api.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/model/category_all_model_data.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';


final class GetAllEcoValueApiRx extends RxResponseInt<GetAllEchoValueModel> {
  final api = GetAllEcoValueApi.instance;

  GetAllEcoValueApiRx({required super.empty, required super.dataFetcher});


  Future<GetAllEchoValueModel?> getAllEcoValueApi() async {
    try {
      GetAllEchoValueModel data = await api.allEcoValueGetApi();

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
