// import 'dart:developer';
// import 'package:dio/dio.dart';
// import 'package:rxdart/streams.dart';
// import '../../../../helpers/toast.dart';
// import '../../../../networks/rx_base.dart';
// import 'update_profile_api.dart';
//
// final class CreateRegistryApiRx extends RxResponseInt<Map<String, dynamic>> {
//   final api = CreateRegistryApi.instance;
//
//   RegisterApiRx({required super.empty, required super.dataFetcher});
//
//   ValueStream get getFileData => dataFetcher.stream;
//
//   Future<bool> register({
//     required String name,
//     required String birthdate,
//     required String avatar,
//
//   }) async {
//     try {
//       // Call the sign-in API
//       Map<String, dynamic> data =
//       await api.registerApi(
//         name: name,
//         birthdate: birthdate,
//         avatar: avatar,
//
//       );
//
//       await handleSuccessWithReturn(data);
//
//       return true;
//     } catch (error) {
//       // Handle error
//       return await handleErrorWithReturn(error);
//     }
//   }
//
//   @override
//   handleSuccessWithReturn(Map<String, dynamic> data) {
//     // Add the data to the stream
//     dataFetcher.sink.add(data);
//
//     return data;
//   }
//
//   @override
//   handleErrorWithReturn(dynamic error) {
//     // Handle API error using DioException
//     if (error is DioException) {
//       if (error.response!.statusCode == 400) {
//         // Show error message from the response
//         ToastUtil.showShortToast(error.response!.data["message"]);
//       } else {
//         // Show general message for other status codes
//         ToastUtil.showShortToast(error.response!.data["message"]);
//       }
//     }
//     // Log the error and add it to the stream
//     log(error.toString());
//     dataFetcher.sink.addError(error);
//
//     return false;
//   }
// }


import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/registry/data/create_registry/api.dart';
import 'package:rociolaca_app_new/helpers/toast.dart';
import 'package:rociolaca_app_new/networks/rx_base.dart';
import 'package:rxdart/rxdart.dart';

final class CreateRegistryApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = CreateRegistryApi.instance;

  CreateRegistryApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  /// Call this method to update profile
  Future<bool> postCreateRegister({
    required String name,
    required String birthdate,
    required File avatar,
  }) async {
    try {
      // Send the request to the API
      Map<String, dynamic> data = await api.createApi(
        name: name,
        birthdate: birthdate,
        avatar: avatar,
      );

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    log("======================================>>>>>>>>>>>>>>>>>>✅ Create Resister successful");
    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      final message = error.response?.data["message"] ?? "Something went wrong";
      ToastUtil.showShortToast(message);
    } else {
      ToastUtil.showShortToast("Unknown error occurred");
    }

    log("❌ Error: $error");
    dataFetcher.sink.addError(error);
    return false;
  }
}
