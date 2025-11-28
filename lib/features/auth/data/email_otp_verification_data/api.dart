import 'dart:convert';

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class EmailOtpVerificationApi {

  static final  EmailOtpVerificationApi _singleton = EmailOtpVerificationApi._internal();

  EmailOtpVerificationApi._internal();

  static  EmailOtpVerificationApi get instance => _singleton;

  Future<Map<String, dynamic>> resendApi({
    required String email,
    required String otp,
    required String action,
  }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "email": email,
        "otp": otp,
        "action": action,

      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.resendOtp(), data));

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
