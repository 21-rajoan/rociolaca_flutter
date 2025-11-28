import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:rociolaca_app_new/features/registry/data/products_add_to_folder/api.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';

final class ProductAddFolderApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = ProductAddFolderApi.instance;
  // Simple in-memory cache to keep added products per folder for immediate persistence in UI
  final Map<String, List<Map<String, dynamic>>> _localCache = {};

  ProductAddFolderApiRx({
    required super.empty,
    required super.dataFetcher,
  });

  ValueStream<Map<String, dynamic>> get getFileData => dataFetcher.stream;

  Future<bool> addProductToFolder({
    required String folderId,
    required List<String> productIds,
  }) async {
    try {
      Map<String, dynamic> data = await api.addProductToFolderApi(
        folderId: folderId,
        productIds: productIds,
      );

      // debug: log the returned data so we can inspect keys (e.g., image fields)
      // ignore: avoid_print
      print('ProductAddFolderApiRx.addProductToFolder -> returned data: $data');

      await handleSuccessWithReturn(data);

      return true;
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  /// Add an item map to the local cache for a folderId
  void cacheAdd(String folderId, Map<String, dynamic> item) {
    final list = _localCache.putIfAbsent(folderId, () => []);
    // avoid duplicates by id if present
    final id = item['id']?.toString();
    if (id != null && list.any((e) => e['id']?.toString() == id)) return;
    list.add(item);
  }

  /// Remove an item from cache by id
  void cacheRemove(String folderId, String itemId) {
    final list = _localCache[folderId];
    if (list == null) return;
    list.removeWhere((e) => e['id']?.toString() == itemId);
  }

  /// Get cached items for a folderId
  List<Map<String, dynamic>> cacheGet(String folderId) {
    return List<Map<String, dynamic>>.from(_localCache[folderId] ?? []);
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    dataFetcher.sink.add(data);
    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      final errorMessage = error.response?.data?["message"] ?? "An unknown error occurred";
      ToastUtil.showShortToast(errorMessage);
    } else {
      // Handle non-Dio errors
      ToastUtil.showShortToast("An unexpected error occurred");
    }

    log(error.toString());
    dataFetcher.sink.addError(error);

    return false;
  }
}
