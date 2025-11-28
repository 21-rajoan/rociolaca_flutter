import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class UpdateProfileApi {
  
  static final UpdateProfileApi _singleton = UpdateProfileApi._internal();
  factory UpdateProfileApi() => _singleton;
  UpdateProfileApi._internal();

  static UpdateProfileApi get instance => _singleton;

  
  Future<Map<String, dynamic>> updateProfile({
    required String name,
    required String gender,
    required String birthday,
    File? avatar,
  }) async {
    try {
      
      final formData = FormData.fromMap({
        'name': name,
        'gender': gender.toLowerCase(),
        'birthday': birthday,
      });

      if (avatar != null) {
        formData.files.add(
          MapEntry(
            'avatar',
            await MultipartFile.fromFile(
              avatar.path,
              filename: avatar.path.split('/').last,
            ),
          ),
        );
      } 
      final response = await postHttp(Endpoints.update(), formData);

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (e) {
   
      rethrow;
    }
  }
}