import 'dart:developer';
import 'package:dio/dio.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../../model/get_guides_data_model.dart';
import 'get_api.dart';

final class GetAllGuidesApiRx extends RxResponseInt<GetGuidesDataModel> {
  final api = GetAllGuidesApi.instance;

  GetAllGuidesApiRx({
    required super.empty,
    required super.dataFetcher,
  });

  Future<GetGuidesDataModel?> getAllGuides() async {
    print("➡️ getAllGuides() called…");

    try {
      print("📡 Calling API: api.getGuides()");
      GetGuidesDataModel data = await api.getGuides();

      print("✅ API SUCCESS — RECEIVED DATA:");
      print(data);

      return handleSuccessWithReturn(data);

    } catch (error) {
      print("❌ ERROR inside getAllGuides(): $error");
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    print("⚠️ handleErrorWithReturn() triggered");

    if (error is DioException) {
      final code = error.response?.statusCode;
      final msg = error.response?.data["message"] ?? "Unknown error";

      print("🚨 DIO ERROR → Status: $code | Message: $msg");
      ToastUtil.showShortToast(msg);
    }

    log("🛑 LOGGED ERROR: ${error.toString()}");

    dataFetcher.sink.addError(error);

    return null;
  }
}
