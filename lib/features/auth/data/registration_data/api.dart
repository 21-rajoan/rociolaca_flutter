import 'dart:convert';

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class RegisterApi {

  static final  RegisterApi _singleton = RegisterApi._internal();

  RegisterApi._internal();

  static  RegisterApi get instance => _singleton;

  Future<Map<String, dynamic>> registerApi({
    required String name,
    required String email,
    required String gender,
    required String birthday,

  }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "name": name,
        "email": email,
        "gender": gender,
        "birthday": birthday,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.register(), data));

      if (response.statusCode == 200) {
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
