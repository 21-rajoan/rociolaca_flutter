import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import '../controller/favorite_controller.dart';

class FavoriteItemsScreen extends StatelessWidget {
  const FavoriteItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FavoriteController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        title: const Text(
          'Favorite Items',
          style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2E3227)),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2E3227)),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: Color(0xFFEBEBEB)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Favorite Items',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: const Color(0xFF2E3227)),
            ),
            SizedBox(height: 6.h),
            Text(
              "All the items you've saved appear here.\nReview anytime and purchase whenever you’re ready.",
              style: TextStyle(fontSize: 13.sp, color: const Color(0xFF8C8C8C), height: 1.4),
            ),
            SizedBox(height: 20.h),

            Expanded(
              child: Obx(() {
                final controller = FavoriteController.to;

                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.hasError.value) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Failed to load favourites"),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () => controller.fetchFavourites(),
                          child: const Text("Retry"),
                        ),
                      ],
                    ),
                  );
                }

                if (controller.favouriteItems.isEmpty) {
                  return Center(
                    child: Text(
                      "No favourite items yet",
                      style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: controller.favouriteItems.length,
                  itemBuilder: (context, index) {
                    final item = controller.favouriteItems[index];
                    final product = item.product;

                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: const Color(0xFFE8E8E8)),
                          color: Colors.white,
                        ),
                        child: Row(
                          children: [
                            // ========== FIXED IMAGE SECTION START ==========
                            Padding(
                              padding: EdgeInsets.all(12.w),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Builder(builder: (context) {
                                  String? imageUrl;

                                  // 1. প্রথমে imageUrl চেক করি (তোমার API এ এটাই প্রাইমারি)
                                  if (product?.imageUrl != null && product!.imageUrl!.isNotEmpty) {
                                    imageUrl = product.imageUrl;
                                  }
                                  // 2. না থাকলে images লিস্ট থেকে primary বা first টা নিবে
                                  else if (product?.images != null && product!.images!.isNotEmpty) {
                                    final primaryImg = product.images!.firstWhere(
                                          (img) => img.isPrimary == 1,
                                      orElse: () => product.images!.first,
                                    );
                                    imageUrl = primaryImg.imageUrl;
                                  }

                                  // যদি কোনো ইমেজ না পাই → ডিফল্ট ইমেজ
                                  if (imageUrl == null || imageUrl.isEmpty) {
                                    return Image.asset(
                                      AppImage.product1,
                                      width: 60.w,
                                      height: 60.h,
                                      fit: BoxFit.cover,
                                    );
                                  }

                                  return Image.network(
                                    imageUrl,
                                    width: 60.w,
                                    height: 60.h,
                                    fit: BoxFit.cover,
                                    loadingBuilder: (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Container(
                                        width: 60.w,
                                        height: 60.h,
                                        color: Colors.grey[200],
                                        child: const Center(
                                          child: CircularProgressIndicator(strokeWidth: 2),
                                        ),
                                      );
                                    },
                                    errorBuilder: (_, __, ___) => Image.asset(
                                      AppImage.product1,
                                      width: 60.w,
                                      height: 60.h,
                                      fit: BoxFit.cover,
                                    ),
                                  );
                                }),
                              ),
                            ),
                            // ========== FIXED IMAGE SECTION END ==========

                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(right: 8.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product?.title ?? 'No title',
                                      style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      '\$${product?.price ?? '0.00'}',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF43A574),
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      product?.shortDescription ?? '',
                                      style: TextStyle(fontSize: 13.sp, color: const Color(0xFF8C8C8C)),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 12.w),
                              child: Container(
                                padding: EdgeInsets.all(6.w),
                                decoration: const BoxDecoration(color: Color(0xFFF0F0F0), shape: BoxShape.circle),
                                child: Icon(Icons.favorite, color: const Color(0xFF77A32B), size: 22.sp),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}