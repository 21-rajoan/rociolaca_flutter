
const String url = "https://rociolaca.softvencefsd.xyz/api";
// ignore: unnecessary_brace_in_string_interps
const String imageUrl = url;

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";

}

// final class PaymentGateway {
//   PaymentGateway._();
//   static String gateway(String orderId) =>  "https://demo.vivapayments.com/web/checkout?ref={$orderId}";
// }

final class Endpoints {
  Endpoints._();
  //backend_url
  //New
  ///>>>>>>>>>>>>>>>>>>>>> auth and forget >>>>>>>>>>>>>>>>>>>>>>>>>///
  static String logIn() => "/login";
  static String register() => "/register";
  static String resendOtp() => "/verify-otp-password";
  static String setPassword () => "/reset-password";
  static String logout() =>"/logout";
  static String emailSend() =>"/forget-password";
  static String sendOtp() => "/verify-otp-password";
  static String addPassword () => "/reset-password";



  ///=========================Home Screen Section Api ======================///
  static String categoryAllApi () => "/products/category";
  static String categoryWiseApi( dynamic  id) => "/products/categoryWise?category_id=$id";
  static String allProductsApi () => "/products";
  static String productDetailsApi(dynamic id) => "/products/details/$id";

  ///=========================Filter Screen Section Api ======================///
  static String getAllEcoValueApi () => "/filter/tags";

  ///=========================Favourite Items Screen Section Api ======================///

  static String favourites() => "/favourites";



///=========================Registry Screen Section Api ======================///

  static String getRegistryApi () => "/registery";
  static String createRegistry() => "/registery";
  static String createFolderRegistry() => "/registery/folder";
  static String getFolderRegistry() => "/registery/slug";
  static String linkCode() => "/qrcode";
  static String addProduct() => "/registery/add/products";



///=========================Profile Update Api ======================///

  static String update() => "/user-update";
  static String changePass() => "/change-password";
  static String allDataGet() => "/me";

///=========================Guides Update Api ======================///
  static String allGuidesGet() => "/guides";




  }
