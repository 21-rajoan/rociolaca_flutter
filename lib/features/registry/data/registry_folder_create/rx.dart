
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class RegistryFolderCreateApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = RegistryFolderCreateApi.instance;

  RegistryFolderCreateApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;



  Future<bool> registryFolderCreate({
    required String id,
    required String name,

  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.registryFolderCreate(name: name, id: id);
      print("nc");
      await handleSuccessWithReturn(data);

      return true;
    } catch (error) {
      // Handle error
      return await handleErrorWithReturn(error);
    }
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
