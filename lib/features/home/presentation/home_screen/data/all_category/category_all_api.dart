import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/model/category_all_model_data.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

final class CategoryAllApi {
  static final CategoryAllApi _singleton = CategoryAllApi._internal();
  CategoryAllApi._internal();

  static CategoryAllApi get instance => _singleton;

  Future<GetAllEchoValueModel> categoryAllGetApi() async {
    try {
      Response response = await getHttp(Endpoints.categoryAllApi());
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
