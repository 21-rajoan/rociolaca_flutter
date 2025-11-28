import 'dart:developer';
import 'package:dio/dio.dart';
import '../../../../networks/rx_base.dart';
import '../../../../helpers/toast.dart';
import '../../model/get_all_data_model.dart';
import 'api.dart';

final class GetAllDataApiRx extends RxResponseInt<GetAllDataModel> {
  final api = GetAllDataApi.instance;

  GetAllDataApiRx({
    required super.empty,
    required super.dataFetcher,
  });

  Future<GetAllDataModel?> getAllData() async {
    dataFetcher.sink.add(empty); // Loading state

    try {
      final GetAllDataModel data = await api.allDataGetApi();
      log("Profile loaded: ${data.message}");
      return handleSuccessWithReturn(data) as GetAllDataModel?;
    } catch (error) {
      handleErrorWithReturn(error);
      return null;
    }
  }

  @override
  dynamic handleSuccessWithReturn(GetAllDataModel data) {
    dataFetcher.sink.add(data);
    return data;
  }

  @override
  dynamic handleErrorWithReturn(dynamic error) {
    String message = "Failed to load data";

    if (error is DioException) {
      if (error.response != null) {
        final status = error.response!.statusCode;
        final data = error.response!.data;

        if ([400, 401, 403, 422].contains(status)) {
          message = data is Map ? (data["message"] ?? message) : message;
          if (status == 401) {
          }
        } else if (status! >= 500) {
          message = "Server error, try again later";
        }
      } else {
        message = switch (error.type) {
          DioExceptionType.connectionTimeout => "Connection timeout",
          DioExceptionType.receiveTimeout => "Slow internet",
          DioExceptionType.cancel => "Request cancelled",
          _ => "No internet connection",
        };
      }

      ToastUtil.showShortToast(message);
      log("GetAllDataApiRx Error: $error");
      dataFetcher.sink.addError(error);
      return null;
    }
    ToastUtil.showShortToast(message);
    log("GetAllDataApiRx Error: $error");
    dataFetcher.sink.addError(error);
    return null;
  }
}