import 'dart:developer';
import 'package:dio/dio.dart';
import '../../../../../../../networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../../../networks/exception_handler/data_source.dart';
import '../../model/get_registry_model_data.dart';

final class GetRegistryApi {
  static final GetRegistryApi _singleton = GetRegistryApi._internal();
  GetRegistryApi._internal();

  static GetRegistryApi get instance => _singleton;

  Future<GetRegistryModel> registryGetApi() async {
    try {
      Response response = await getHttp(Endpoints.getRegistryApi());
      if (response.statusCode == 200) {
        final data = GetRegistryModel.fromJson(response.data);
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
