import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/registry/model/registry_folder_get_model_data.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class RegistryFolderGetApi {

  static final  RegistryFolderGetApi _singleton = RegistryFolderGetApi._internal();

  RegistryFolderGetApi._internal();

  static  RegistryFolderGetApi get instance => _singleton;


  Future<RegistryFolderGetModelData> registryFolderGet(String slug) async {
    try {

      // Make the POST request
      Response response = ( await getHttp("${Endpoints.getFolderRegistry()}/$slug"));
      if (response.statusCode == 200) {
        final data = RegistryFolderGetModelData.fromJson(response.data);
        //ToastUtil.showShortToast(' verified Successfully');
        return data;

      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during signup: $error");
      rethrow;
    }
  }

}
