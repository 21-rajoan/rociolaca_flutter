import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rociolaca_app_new/features/registry/data/get_registry/get_registry_api.dart';
import 'package:rociolaca_app_new/features/registry/model/get_registry_model_data.dart';
import '../../../../../../../helpers/toast.dart';
import '../../../../../../../networks/rx_base.dart';

final class GetRegistryRx extends RxResponseInt<GetRegistryModel> {
  final api = GetRegistryApi.instance;

  GetRegistryRx({required super.empty, required super.dataFetcher});

  Future<GetRegistryModel?> getRegistry() async {
    try {
      GetRegistryModel data = await api.registryGetApi();

      log("=========>>>>>>>>>>Show data: $data");
      return handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else if (error.response!.statusCode == 401) {
      } else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return null;
  }
}
