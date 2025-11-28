import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/model/category_wise_model.dart'
    hide ProductDetailsModel;
import 'package:rociolaca_app_new/features/home/presentation/home_screen/model/category_all_model_data.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/widget/category_chip.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/widget/home_app_bar.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/widget/product_grid.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/widget/search_bar_widget.dart';
import 'package:rociolaca_app_new/features/home/presentation/item_details_screen/item_details_screen.dart';
import 'package:rociolaca_app_new/helpers/ui_helpers.dart';
import 'package:rociolaca_app_new/networks/api_acess.dart';
import 'package:rociolaca_app_new/features/profile_screen/model/get_all_data_model.dart';
import 'dart:async';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _userName = '';
  String? _avatarUrl;
  bool _isLoading = true;
  StreamSubscription<GetAllDataModel>? _profileSub;

  @override
  void initState() {
    super.initState();
    // Fetch profile data from API
    try {
      getAllDataApiRxObj.getAllData();
    } catch (_) {}

    // Listen for profile updates
    _profileSub = getAllDataApiRxObj.dataFetcher.stream.listen((GetAllDataModel model) {
      final user = model.data?.user;
      if (mounted && user != null) {
        setState(() {
          _userName = user.name ?? _userName;
          _avatarUrl = user.avatarUrl;
          _isLoading = false;
        });
      }
    }, onError: (err) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
    categoryAllRxObj.getCategoryAllApi();
    categoryWiseRxObj.getCategoryWiseApi("");
  }

  @override
  void dispose() {
    _profileSub?.cancel();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(86),
        child: HomeAppBar(
          userName: _isLoading ? "Loading..." : _userName,
          avatarUrl: _avatarUrl,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(12.h),
              const SearchBarWidget(
                hintText: '',
              ),
              SizedBox(height: 12.h),
              ///====================Horizontal Scroll category==========??
              StreamBuilder(
                stream: categoryAllRxObj.dataFetcher,
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.allPrimaryColor,
                      ),
                    );
                  } else if (asyncSnapshot.hasError) {
                    return Center(
                      child: Text('Error: ${asyncSnapshot.error}'),
                    );
                  } else if (!asyncSnapshot.hasData ||
                      asyncSnapshot.data?.data == null) {
                    return const Center(
                      child: Text('No data available.'),
                    );
                  }

                  final List<Datum>? categoryData = asyncSnapshot.data?.data;

                  // Create categories list with "All" as first item
                  final List<CategoryItem> categories = [
                    CategoryItem(id: 0, name: 'All'), // Default "All" category
                  ];

                  // Add API categories if available
                  if (categoryData != null && categoryData.isNotEmpty) {
                    categories.addAll(
                      categoryData.map((datum) => CategoryItem(
                        id: datum.id ?? 0,
                        name: datum.name ?? 'Unknown',
                      )).toList(),
                    );
                  }

                  return CategoryChipsList(
                    categories: categories,
                    onSelected: (index, name, id) {
                      // If "All" is selected (id = 0), pass empty string to get all products
                      final categoryId = id == 0 ? "" : id.toString();
                      categoryWiseRxObj.getCategoryWiseApi(categoryId);
                      log("============>>>Parent received: Index $index, Name: $name, ID: $id");
                    },
                  );
                },
              ),
              SizedBox(height: 12.h),

              Expanded(
                child: StreamBuilder<CategoryWiseModel>(
                  stream: categoryWiseRxObj.dataFetcher,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(color: AppColors.allPrimaryColor),
                      );
                    }

                    if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}"));
                    }

                    // More robust null checking
                    final data = snapshot.data;
                    if (data == null ||
                        data.data == null ||
                        data.data?.data == null ||
                        data.data!.data!.isEmpty) {
                      return const Center(child: Text("No products available"));
                    }

                    final value = data.data!.data!;

                    return GridView.builder(
                      padding: EdgeInsets.zero,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 13.h,
                        crossAxisSpacing: 13.w,
                        childAspectRatio: 0.58,
                      ),
                      itemCount: value.length,
                      itemBuilder: (context, index) {
                        final item = value[index];

                        // Safe null handling for images
                        final primaryImages = item.images
                            ?.where((e) => e.isPrimary == 1)
                            .map((e) => e.imageUrl ?? "")
                            .where((url) => url.isNotEmpty)
                            .toList() ?? [];

                        print(">>>>>>>>>>>> Primary Image List: $primaryImages");

                        return ProductCard(
                          onTapItem: () {


                            Get.to(ItemDetailsScreen(data: item)

                           // NavigationService.navigateToWithArgs(Routes.itemDetailsScreen, {
                           //   "data":item
                           // }

                           );
                          },
                          imageAsset: primaryImages.isNotEmpty ? primaryImages.first : "",
                          title: item.title ?? "",
                          description: item.shortDescription ?? "",
                          label: 'Premium',
                          price: '\$${item.price ?? "0"}',
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}