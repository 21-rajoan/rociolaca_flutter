import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

class ChangePasswordRx extends RxResponseInt<Map<String, dynamic>> {
  final ChangePasswordApi _api = ChangePasswordApi.instance;

  ChangePasswordRx({
    required super.empty,
    required super.dataFetcher,
  });

  ValueStream<Map<String, dynamic>> get getResponse => dataFetcher.stream;

  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    try {
      final Map<String, dynamic> result = await _api.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
        newPasswordConfirmation: newPasswordConfirmation,
      );

      handleSuccessWithReturn(result);
      return true;
    } on DioException catch (e) {
      _handleDioError(e);
      return false;
    } catch (e) {
      ToastUtil.showShortToast("Network error. Please try again.");
      handleErrorWithReturn(e);
      return false;
    }
  }

  void _handleDioError(DioException e) {
    String message = "Something went wrong";

    if (e.response != null) {
      final data = e.response!.data;

      if (data is Map<String, dynamic>) {
        if (data.containsKey("message")) {
          message = data["message"];
        }

        if (e.response!.statusCode == 422) {
          final errors = data["errors"] as Map<String, dynamic>?;
          if (errors != null && errors.isNotEmpty) {
            message = errors.values.first.first.toString();
          }
        }
      } else if (data is String) {
        message = data;
      }
    }

    handleErrorWithReturn(e);
  }

  @override
  dynamic handleSuccessWithReturn(Map<String, dynamic> data) {
    dataFetcher.sink.add(data);
    return data;
  }

  @override
  dynamic handleErrorWithReturn(dynamic error) {
    log("Change Password Error: $error");
    dataFetcher.sink.addError(error);
    return error;
  }
}