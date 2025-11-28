import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/profile_screen/data/update_profile/update_profile_api.dart';
import 'package:rxdart/rxdart.dart';
import 'package:rociolaca_app_new/helpers/toast.dart';
import '../../../../networks/rx_base.dart';

final class UpdateProfileApiRx
    extends RxResponseInt<Map<String, dynamic>> {
  final UpdateProfileApi _api = UpdateProfileApi.instance;

  UpdateProfileApiRx({
    required super.empty,
    required super.dataFetcher,
  });

  ValueStream<Map<String, dynamic>> get getFileData => dataFetcher.stream;

  Future<bool> updateProfile({
    required String name,
    required String gender,
    required String birthday,
    File? avatar,
  }) async {
    try {
      final data = await _api.updateProfile(
        name: name,
        gender: gender,
        birthday: birthday,
        avatar: avatar,
      );

      await handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

 
  @override
  Future<Map<String, dynamic>> handleSuccessWithReturn(
    Map<String, dynamic> data,
  ) async {
    dataFetcher.sink.add(data);
    return data;
  }

  
  @override
  Future<bool> handleErrorWithReturn(dynamic error) async {
    String message = 'Something went wrong';

    if (error is DioException && error.response != null) {
      final resp = error.response!;
      final body = resp.data;

      if (body is Map<String, dynamic> && body['message'] != null) {
        message = body['message'] as String;
      } else if (resp.statusCode == 400) {
        message = 'Bad request';
      } else {
        message = 'Server error (${resp.statusCode})';
      }
    }

    ToastUtil.showShortToast(message);
    log('UpdateProfileApiRx error: $error');
    dataFetcher.sink.addError(error);
    return false;
  }
}