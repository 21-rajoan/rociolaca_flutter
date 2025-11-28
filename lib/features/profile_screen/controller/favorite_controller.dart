// favorite_controller.dart
import 'package:get/get.dart';

import '../../../networks/api_acess.dart';
import '../model/get_favourite_items.dart';

class FavoriteController extends GetxController {
  static FavoriteController get to => Get.find();

  final rx = getFavouriteItemsRxObj;

  var isLoading = true.obs;
  var hasError = false.obs;
  var errorMessage = "".obs;
  var favouriteItems = <Datum>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchFavourites();

    rx.dataFetcher.stream.listen(
          (data) {
        favouriteItems.assignAll(data.data ?? []);
        isLoading(false);
        hasError(false);
      },
      onError: (error) {
        hasError(true);
        errorMessage(error.toString());
        isLoading(false);
      },
    );
  }

  void fetchFavourites() {
    isLoading(true);
    hasError(false);
    rx.fetchFavouriteItems();
  }

  Future<void> onRefresh() async {
    fetchFavourites();
  }
}