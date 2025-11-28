// import 'dart:convert';
//
// import 'package:dio/dio.dart';
// import '../../../../networks/dio/dio.dart';
// import '../../../../networks/endpoints.dart';
// import '../../../../networks/exception_handler/data_source.dart';
//
//
// final class CreateRegistryApi {
//
//   static final  CreateRegistryApi _singleton = CreateRegistryApi._internal();
//
//   CreateRegistryApi._internal();
//
//   static  CreateRegistryApi get instance => _singleton;
//
//   Future<Map<String, dynamic>> createApi({
//     required String name,
//     required String birthdate,
//     required String avatar,
//
//   }) async {
//
//     try {
//       // Create the request data map
//       Map<String, dynamic> data = {
//         "name": name,
//         "birthdate": birthdate,
//         "avatar": avatar,
//       };
//       // Make the POST request
//       Response response = ( await postHttp(Endpoints.createRegistry(), data));
//
//       if (response.statusCode == 200) {
//         final data = json.decode(json.encode(response.data));
//         //ToastUtil.showShortToast(' verified Successfully');
//         return data;
//
//       } else {
//         throw DataSource.DEFAULT.getFailure();
//       }
//     } catch (error) {
//       print("Error during signup: $error");
//       rethrow;
//     }
//   }
// }


import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/helpers/toast.dart';
import 'package:rociolaca_app_new/networks/exception_handler/data_source.dart';
import '../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class CreateRegistryApi {
  static final CreateRegistryApi _singleton =
  CreateRegistryApi._internal();
  CreateRegistryApi._internal();
  static CreateRegistryApi get instance => _singleton;

  Future<Map<String, dynamic>> createApi({
    required String name,
    required String birthdate,
    required File avatar,
  }) async {
    try {
      // Convert File to MultipartFile
      String fileName = avatar.path.split('/').last;
      MultipartFile multipartImage = await MultipartFile.fromFile(
        avatar.path,
        filename: fileName,
      );

      FormData formData = FormData.fromMap({
        "name": name,
        "birthdate": birthdate,
        "avatar": multipartImage,
      });

      Response response = await postHttp(Endpoints.createRegistry(), formData);


      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        ToastUtil.showShortToast("Create successfully");
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
