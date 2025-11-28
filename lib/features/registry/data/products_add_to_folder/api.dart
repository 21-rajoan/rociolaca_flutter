import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class ProductAddFolderApi {
  static final ProductAddFolderApi _singleton = ProductAddFolderApi._internal();

  ProductAddFolderApi._internal();

  static ProductAddFolderApi get instance => _singleton;

  Future<Map<String, dynamic>> addProductToFolderApi({
    required String folderId,
    required List<String> productIds,
  }) async {
    try {
      Map<String, dynamic> data = {
        "folder_id": folderId,
        "product_ids": productIds,
      };
      // debug: print request payload
      // ignore: avoid_print
      print('ProductAddFolderApi.request -> ${data}');

      Response response = await postHttp(Endpoints.addProduct(), data);

      // debug: print response status & data
      // ignore: avoid_print
      print('ProductAddFolderApi.response.status: ${response.statusCode}');
      // ignore: avoid_print
      print('ProductAddFolderApi.response.data: ${response.data}');

      if (response.statusCode == 200) {
        final responseData = json.decode(json.encode(response.data));
        return responseData;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // ignore: avoid_print
      print("Error during ProductAddFolderApi call: $error");
      rethrow;
    }
  }
}
