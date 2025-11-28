import 'dart:developer';
import 'package:dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../model/get_all_data_model.dart';

final class GetAllDataApi {
  static final GetAllDataApi _singleton = GetAllDataApi._internal();
  factory GetAllDataApi() => _singleton;
  GetAllDataApi._internal();

  static GetAllDataApi get instance => _singleton;

  Future<GetAllDataModel> allDataGetApi() async {
    try {
      final Response response = await getHttp(Endpoints.allDataGet());

      if (response.statusCode == 200) {
        final data = GetAllDataModel.fromJson(response.data);
        log("All Data API Success: ${data.message}");
        return data;
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } on DioException catch (e) {
      log("Dio Error: ${e.message}");
      rethrow;
    } catch (error) {
      log("Unexpected Error: $error");
      rethrow;
    }
  }
}