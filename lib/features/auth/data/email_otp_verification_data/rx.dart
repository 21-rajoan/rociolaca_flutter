import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import '../../../../constants/app_constants.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class EmailOtpVerificationApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = EmailOtpVerificationApi.instance;

  EmailOtpVerificationApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> resend({
    required String email,
    required String otp,
    required String action,
  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.resendApi(
        email: email,
        otp: otp,
        action: action,
      );

      String token = data['data']['accsess_token']['original']['access_token'];
      log(">>>>>>>>>>>>>>> login token is : $token");
      await handleSuccessWithReturn(data);

      return true;
    } catch (error) {
      // Handle error
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {

    String token = data['data']['accsess_token']['original']['access_token'];
    // Add the data to the stream
    appData.write(kKeyAccessToken, token);
    appData.write(kKeyIsLoggedIn, true);

    // Update DioSingleton with the new token
    DioSingleton.instance.update(token);

    dataFetcher.sink.add(data);

    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    // Handle API error using DioException
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        // Show error message from the response
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else {
        // Show general message for other status codes
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    // Log the error and add it to the stream
    log(error.toString());
    dataFetcher.sink.addError(error);

    return false;
  }
}
