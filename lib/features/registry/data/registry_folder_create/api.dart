import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class RegistryFolderCreateApi {
  static final RegistryFolderCreateApi _singleton = RegistryFolderCreateApi._internal();

  RegistryFolderCreateApi._internal();

  static RegistryFolderCreateApi get instance => _singleton;

  Future<Map<String, dynamic>> registryFolderCreate(
      {required String name, required String id}) async {
    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "name": name,
        "registry_id": id,
      };
      // Make the POST request
      Response response =
          (await postHttp(Endpoints.createFolderRegistry(), data));

      if (response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        //ToastUtil.showShortToast(' verified Successfully');
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during signup: $error");
      rethrow;
    }
  }
}
