import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/helpers/ui_helpers.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/features/scan/widgets/ingredient_item_widget.dart';
import 'package:rociolaca_app_new/features/scan/widgets/option_tile_widget.dart';
import 'package:rociolaca_app_new/features/scan/widgets/recommendation_item_widget.dart';
import 'package:rociolaca_app_new/features/scan/widgets/product_header_widget.dart';

class ScanResultDetailsScreen extends StatefulWidget {
  final ScrollController? scrollController;
  const ScanResultDetailsScreen({super.key, this.scrollController});

  @override
  State<ScanResultDetailsScreen> createState() =>
      _ScanResultDetailsScreenState();
}

class _ScanResultDetailsScreenState extends State<ScanResultDetailsScreen> {
  bool _isOtherIngredientsExpanded = false;

  void _showIngredientDetails(BuildContext context, String ingredientName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(14.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          ingredientName,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.circle, color: Colors.orange, size: 10),
                      UIHelper.horizontalSpace(6.w),
                      Text("Moderate risk",
                          style: TextStyle(fontSize: 14.sp, color: Colors.black))
                    ],
                  ),
                  UIHelper.verticalSpace(12.h),
                  Text("Details",
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.black)),
                  UIHelper.verticalSpace(8.h),
                  Text(
                    "This ingredient is a petroleum derivative used as a moisturizer. It may contain impurities like MOAH, which can be carcinogenic. The refining process reduces but cannot fully eliminate them. MOSH compounds may accumulate in the body. Avoid in lip products.",
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                  UIHelper.verticalSpace(20.h),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 50.w,
                height: 6.h,
                margin: EdgeInsets.only(bottom: 12.h),
                decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2.r)),
              ),
            ],
          ),
          ProductHeaderWidget(
            image: AppImage.cream,
            title: "Johnson’s Cream",
            brand: "Johnson & Johnson",
            scoreText: "25/100 (Poor)",
          ),
          UIHelper.verticalSpace(60.h),
          Text("Ingredients",
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black)),
          UIHelper.verticalSpace(10.h),
            IngredientItemWidget(
              name: "Paraffinum liquidum",
              riskLevel: "Moderate risk",
              color: Colors.orange,
              onTapInfo: () => _showIngredientDetails(context, "Paraffinum liquidum")),
            IngredientItemWidget(
              name: "C11-13 isoparaffin",
              riskLevel: "Moderate risk",
              color: Colors.orange,
              onTapInfo: () => _showIngredientDetails(context, "C11-13 isoparaffin")),
            IngredientItemWidget(
              name: "Ceresin",
              riskLevel: "Moderate risk",
              color: Colors.orange,
              onTapInfo: () => _showIngredientDetails(context, "Ceresin")),
            IngredientItemWidget(
              name: "Phenoxyethanol",
              riskLevel: "Low risk",
              color: Colors.green,
              onTapInfo: () => _showIngredientDetails(context, "Phenoxyethanol")),
          UIHelper.verticalSpace(4.h),
          _buildOtherIngredients(),
          if (_isOtherIngredientsExpanded)
            Column(
              children: List.generate(
                5,
                (index) => IngredientItemWidget(
                  name: "Aqua (Water)",
                  riskLevel: "Risk-free",
                  color: Colors.green,
                  onTapInfo: () => _showIngredientDetails(context, "Aqua (Water)"),
                ),
              ),
            ),
          UIHelper.verticalSpace(24.h),
          Text("Options",
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black)),
          UIHelper.verticalSpace(10.h),
            OptionTileWidget(icon: Icons.favorite_border, text: "Add to favorites items", onTap: () {/* keep existing behavior */}),
          UIHelper.verticalSpace(8.h),
            OptionTileWidget(icon: Icons.delete_outline, text: "Delete from history", danger: true, onTap: () {/* keep existing behavior */}),
          UIHelper.verticalSpace(24.h),
          Text("Recommendations",
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black)),
          UIHelper.verticalSpace(10.h),
          RecommendationItemWidget(
              image: AppImage.product7,
              title: "Ceme hydratante bio",
              brand: "Pommette",
              rating: "Excellent",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RecommendationDetailsScreen(
                      image: AppImage.product7,
                      title: "Ceme hydratante bio",
                      brand: "Pommette",
                      rating: "Excellent",
                    ),
                  ),
                );
              }),
          UIHelper.verticalSpace(8.h),
          RecommendationItemWidget(
              image: AppImage.product8,
              title: "Ceme hydratante bio",
              brand: "La Rosée",
              rating: "Excellent",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RecommendationDetailsScreen(
                      image: AppImage.product8,
                      title: "Ceme hydratante bio",
                      brand: "La Rosée",
                      rating: "Excellent",
                    ),
                  ),
                );
              }),
          UIHelper.verticalSpace(8.h),
          RecommendationItemWidget(
              image: AppImage.product9,
              title: "Ceme hydratante bio",
              brand: "A-Derma",
              rating: "Excellent",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RecommendationDetailsScreen(
                      image: AppImage.product9,
                      title: "Ceme hydratante bio",
                      brand: "A-Derma",
                      rating: "Excellent",
                    ),
                  ),
                );
              }),
          UIHelper.verticalSpace(20.h),
        ],
      ),
    );
  }

  // Ingredient row items are rendered by `IngredientItemWidget`.

  Widget _buildOtherIngredients() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isOtherIngredientsExpanded = !_isOtherIngredientsExpanded;
        });
      },
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("12 other ingredients",
                      style: TextStyle(fontSize: 14.sp, color: Colors.black)),
                  UIHelper.verticalSpace(4.h),
                  Row(
                    children: [
                      const Icon(Icons.circle, color: Colors.green, size: 10),
                      UIHelper.horizontalSpace(8.w),
                      Text("Risk-free",
                          style:
                              TextStyle(fontSize: 14.sp, color: Colors.black)),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              _isOtherIngredientsExpanded
                  ? Icons.expand_less
                  : Icons.expand_more,
              color: Colors.grey,
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }

  // Option tiles are rendered by `OptionTileWidget`.

  // Recommendation items are rendered by `RecommendationItemWidget`.

  @override
  Widget build(BuildContext context) {
    if (widget.scrollController != null) {
      return _buildContent(context);
    }
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("Scan Item details",
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: _buildContent(context),
    );
  }
}

// ================== NEW SCREEN ==================

class RecommendationDetailsScreen extends StatelessWidget {
  final String image;
  final String title;
  final String brand;
  final String rating;

  const RecommendationDetailsScreen({
    super.key,
    required this.image,
    required this.title,
    required this.brand,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Recommendations",
            style: TextStyle(color: Colors.black)),
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductHeaderWidget(
              image: image,
              title: title,
              brand: brand,
              scoreText: "100/100 ($rating)",
            ),
            UIHelper.verticalSpace(20.h),
            Text("Get It From Our Store",
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black)),
            UIHelper.verticalSpace(4.h),
            Text("You can check details and purchase this safe alternative today.",
                style: TextStyle(fontSize: 13.sp, color: Colors.black54)),
            UIHelper.verticalSpace(20.h),
            Text("Ingredients",
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black)),
            UIHelper.verticalSpace(10.h),
            _buildIngredient("Paraffinum liquidum"),
            _buildIngredient("C11-13 Isoparaffin"),
            _buildIngredient("Ceresin"),
            _buildIngredient("Phenoxyethanol"),
            _buildIngredient("Phenoxyethanol"),
            _buildIngredient("Phenoxyethanol"),
            UIHelper.verticalSpace(20.h),
            Text("Options",
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black)),
            UIHelper.verticalSpace(10.h),
            _buildOption(Icons.favorite_border, "Add to favorites items"),
            UIHelper.verticalSpace(8.h),
            _buildOption(Icons.delete_outline, "Delete from history",
                isDelete: true),
          ],
        ),
      ),
    );
  }

  Widget _buildIngredient(String name) {
    return IngredientItemWidget(
      name: name,
      riskLevel: "Risk-free",
      color: Colors.green,
      onTapInfo: null,
    );
  }

  Widget _buildOption(IconData icon, String text, {bool isDelete = false}) {
    return OptionTileWidget(icon: icon, text: text, danger: isDelete, onTap: null);
  }
}
