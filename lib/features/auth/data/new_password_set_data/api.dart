import 'dart:convert';

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class NewPasswordSetApi {

  static final  NewPasswordSetApi _singleton = NewPasswordSetApi._internal();

  NewPasswordSetApi._internal();

  static  NewPasswordSetApi get instance => _singleton;

  Future<Map<String, dynamic>> NewPasswordSetApiApi({
    required String password,
    required String password_confirmation,

  }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "password": password,
        "password_confirmation": password_confirmation,


      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.setPassword(), data));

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
