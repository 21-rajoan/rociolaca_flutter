import 'package:dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../../model/get_guides_data_model.dart';

final class GetAllGuidesApi {
  static final GetAllGuidesApi _singleton = GetAllGuidesApi._internal();
  GetAllGuidesApi._internal();

  static GetAllGuidesApi get instance => _singleton;

  Future<GetGuidesDataModel> getGuides() async {
    print("📡 [API HIT] → Endpoint: ${Endpoints.allGuidesGet()}");

    try {
      Response response = await getHttp(Endpoints.allGuidesGet());

      print("📥 [RESPONSE STATUS] → ${response.statusCode}");
      print("📥 [RAW RESPONSE] → ${response.data}");

      if (response.statusCode == 200) {
        final data = GetGuidesDataModel.fromJson(response.data);
        print("✅ [PARSED RESPONSE] → $data");
        return data;
      } else {
        print("❌ [UNEXPECTED STATUS] → ${response.statusCode}");
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("🔥 [EXCEPTION IN getGuides()] → $error");
      rethrow;
    }
  }
}
