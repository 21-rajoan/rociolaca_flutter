import 'package:rociolaca_app_new/features/auth/data/registration_data/rx.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/data/category_wise_products/category_wise_rx.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/data/get_all_ecovalue/rx.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/model/category_all_model_data.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/model/category_wise_model.dart';
import 'package:rociolaca_app_new/features/home/presentation/item_details_screen/model/product_details_model.dart';
import 'package:rociolaca_app_new/features/profile_screen/data/update_profile/update_profile_rx.dart';
import 'package:rociolaca_app_new/features/registry/data/create_registry/rx.dart';
import 'package:rociolaca_app_new/features/registry/data/get_registry/get_registry_rx.dart';
import 'package:rociolaca_app_new/features/registry/data/products_add_to_folder/rx.dart';
import 'package:rociolaca_app_new/features/registry/model/registry_folder_get_model_data.dart';
import 'package:rociolaca_app_new/features/registry/model/get_registry_model_data.dart';
import 'package:rxdart/rxdart.dart';
import '../features/auth/data/email_otp_verification_data/rx.dart';
import '../features/auth/data/email_send_data/email_send_rx.dart';
import '../features/auth/data/log_out_data/rx.dart';
import '../features/auth/data/login_data/rx.dart';
import '../features/auth/data/new_password_set_data/rx.dart';
import '../features/auth/data/otp_verification_data/rx.dart';
import '../features/auth/data/password_set_data/rx.dart';
import '../features/guides/data/all_get/get_rx.dart';
import '../features/guides/model/get_guides_data_model.dart';
import '../features/home/presentation/home_screen/data/all_category/category_all_rx.dart';
import '../features/home/presentation/item_details_screen/data/favourite/favourite_rx.dart';
import '../features/home/presentation/item_details_screen/data/product_details/rx.dart';
import '../features/profile_screen/data/change_password/rx.dart';
import '../features/profile_screen/data/get_favourite_items/rx.dart';
import '../features/profile_screen/data/get_me_all_data/rx.dart';
import '../features/profile_screen/model/get_all_data_model.dart';
import '../features/profile_screen/model/get_favourite_items.dart';
import '../features/registry/data/registry_folder_create/rx.dart';
import '../features/registry/data/registry_folder_get/rx.dart';

/// ======================== post ==========================

LogInApiRx logInApiRxObj = LogInApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

RegisterApiRx registerApiRxObj = RegisterApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

EmailOtpVerificationApiRx resendOtpApiRxObj = EmailOtpVerificationApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);


PasswordSetApiRx passwordSetApiRx = PasswordSetApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);


LogOutApiRx logOutApiRxObj = LogOutApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

EmailSendApiRx emailSendApiRxObj = EmailSendApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

OtpVerificationApiRx sendOtpApiRxObj = OtpVerificationApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);


NewPasswordSetApiRx newPasswordSetApiRx = NewPasswordSetApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);


CreateRegistryApiRx createRegistryApiRxObj = CreateRegistryApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

RegistryFolderCreateApiRx registryFolderCreateApiRxObj = RegistryFolderCreateApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

RegistryFolderGetApiRx registryFolderGetApiRx = RegistryFolderGetApiRx(
	empty: RegistryFolderGetModelData(),
	dataFetcher: BehaviorSubject<RegistryFolderGetModelData>());

UpdateProfileApiRx updateProfileApiRxObj = UpdateProfileApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

ProductAddFolderApiRx productAddFolderApiRxObj = ProductAddFolderApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

FavouriteItemApiRx favouriteItemApiRxObj = FavouriteItemApiRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

ChangePasswordRx changePasswordRxObj = ChangePasswordRx(
	empty: <String, dynamic>{},
	dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);


/// ========================== Get ====================


CategoryAllRx categoryAllRxObj = CategoryAllRx(
		empty: GetAllEchoValueModel(),
		dataFetcher: BehaviorSubject<GetAllEchoValueModel>());


CategoryWiseRx categoryWiseRxObj = CategoryWiseRx(
		empty: CategoryWiseModel(),
		dataFetcher: BehaviorSubject<CategoryWiseModel>());



GetRegistryRx getRegistryRxObj = GetRegistryRx(
		empty: GetRegistryModel(),
		dataFetcher: BehaviorSubject<GetRegistryModel>());

GetFavouriteItemsRx getFavouriteItemsRxObj = GetFavouriteItemsRx(
		empty: GetFavouriteItemsModel(),
		dataFetcher: BehaviorSubject<GetFavouriteItemsModel>());


GetAllDataApiRx getAllDataApiRxObj = GetAllDataApiRx(
		empty: GetAllDataModel(),
		dataFetcher: BehaviorSubject<GetAllDataModel>());



ProductDetailsRx productDetailsRxObj = ProductDetailsRx(
	empty: ProductsDetailsModel(),
	dataFetcher: BehaviorSubject<ProductsDetailsModel>(),
);

GetAllGuidesApiRx getAllGuidesApiRxObj = GetAllGuidesApiRx(
		empty: GetGuidesDataModel(),
		dataFetcher: BehaviorSubject<GetGuidesDataModel>());

GetAllEcoValueApiRx getAllEcoValueApiRxObj = GetAllEcoValueApiRx(
		empty: GetAllEchoValueModel(),
		dataFetcher: BehaviorSubject<GetAllEchoValueModel>());


// GetDoctorChatRx getDoctorChatMessagesRxObj = GetDoctorChatRx(
// 		empty: [],
// 		dataFetcher: BehaviorSubject<List<DoctorChatModel>>());


