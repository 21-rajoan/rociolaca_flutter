import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/model/category_all_model_data.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

final class GetAllEcoValueApi {
  static final GetAllEcoValueApi _singleton = GetAllEcoValueApi._internal();
  GetAllEcoValueApi._internal();

  static GetAllEcoValueApi get instance => _singleton;

  Future<GetAllEchoValueModel> allEcoValueGetApi() async {
    try {
      Response response = await getHttp(Endpoints.getAllEcoValueApi());
      if (response.statusCode == 200) {
        final data =  GetAllEchoValueModel.fromJson(response.data);
        log("========>>>>>>>>>>>>:$data");
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
