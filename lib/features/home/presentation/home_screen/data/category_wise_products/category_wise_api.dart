import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../model/category_wise_model.dart';
import '/networks/endpoints.dart';


final class CategoryWiseApi {
  static final CategoryWiseApi _singleton =
  CategoryWiseApi._internal();
  factory CategoryWiseApi() => _singleton;
  CategoryWiseApi._internal();

  static CategoryWiseApi get instance => _singleton;

  Future<CategoryWiseModel> categoryWiseGetApi({dynamic id}) async {
    try {
      // If id is null or empty, fetch all products endpoint instead
      final String endpoint = (id == null || id.toString().isEmpty)
          ? Endpoints.allProductsApi()
          : Endpoints.categoryWiseApi(id);
      Response response = await getHttp(endpoint);
      if (response.statusCode == 200) {
        final data = CategoryWiseModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}