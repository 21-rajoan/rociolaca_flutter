import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

class ChangePasswordApi {
  ChangePasswordApi._();
  static final ChangePasswordApi _instance = ChangePasswordApi._();
  static ChangePasswordApi get instance => _instance;

  Future<Map<String, dynamic>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    try {
      final Map<String, dynamic> requestData = {
        "old_password": oldPassword,
        "new_password": newPassword,
        "new_password_confirmation": newPasswordConfirmation,
      };

      final Response response = await postHttp(
        Endpoints.changePass(),
        requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data is String
            ? json.decode(response.data)
            : response.data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }
}