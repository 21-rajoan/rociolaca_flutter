import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/home/presentation/item_details_screen/model/product_details_model.dart';
import 'package:rociolaca_app_new/networks/exception_handler/data_source.dart';
import 'package:rociolaca_app_new/networks/dio/dio.dart';
import 'package:rociolaca_app_new/networks/endpoints.dart';


final class ProductDetailsApi {
  static final ProductDetailsApi _singleton =
  ProductDetailsApi._internal();
  factory ProductDetailsApi() => _singleton;
  ProductDetailsApi._internal();

  static ProductDetailsApi get instance => _singleton;

  Future<ProductsDetailsModel> productDetailsGetApi({dynamic id}) async {
    try {
      final Response response = await getHttp(Endpoints.productDetailsApi(id));
      if (response.statusCode == 200) {
        final data = ProductsDetailsModel.fromJson(response.data);
        return data;
      }
      throw DataSource.DEFAULT.getFailure();
    } catch (error) {
      // Bubble Dio errors and others up for higher-level handlers to manage
      rethrow;
    }
  }
}