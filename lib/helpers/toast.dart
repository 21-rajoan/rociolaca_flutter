import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

final class ToastUtil {
  ToastUtil._();
  static String _truncate(String s, [int max = 140]) {
    if (s.length <= max) return s;
    return '${s.substring(0, max - 3)}...';
  }

  static void showLongToast(String message) {
    String trn = message.tr;
    final text = _truncate(trn, 140);
    Fluttertoast.showToast(
      msg: text,
      toastLength: Toast.LENGTH_LONG,
    );
  }

  static void showShortToast(String message) {
    final trn = message.tr;
    final text = _truncate(trn, 120);
    Fluttertoast.showToast(
      msg: text,
      toastLength: Toast.LENGTH_SHORT,
    );
  }

  static void showNoInternetToast() {
    Fluttertoast.showToast(
      msg: "Please check your internet connection".tr,
      toastLength: Toast.LENGTH_SHORT,
    );
  }

  static void showNotLoggedInToast() {
    Fluttertoast.showToast(
      msg: "Please login to perform this operation".tr,
      toastLength: Toast.LENGTH_SHORT,
    );
  }
}
