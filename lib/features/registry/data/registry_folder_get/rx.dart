
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../../model/registry_folder_get_model_data.dart';
import 'api.dart';

final class RegistryFolderGetApiRx extends RxResponseInt<RegistryFolderGetModelData> {
  final api = RegistryFolderGetApi.instance;

  RegistryFolderGetApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;


  Future<RegistryFolderGetModelData> registryFolderGet(String slug) async {
    try {
      // Call the sign-in API
      RegistryFolderGetModelData data =
      await api.registryFolderGet(slug);

      return handleSuccessWithReturn(data);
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
