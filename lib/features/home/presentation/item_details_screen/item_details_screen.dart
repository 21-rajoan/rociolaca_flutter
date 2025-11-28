import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/model/category_wise_model.dart';
import 'package:rociolaca_app_new/features/home/presentation/item_details_screen/widget/add_to_registry_screen.dart';
import 'package:rociolaca_app_new/features/home/presentation/item_details_screen/widget/image_carousel.dart';
import '../../../../common_widget/custom_app_bar.dart';
import '../../../../networks/api_acess.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/endpoints.dart';
import 'model/product_details_model.dart';
import 'checkout_screen.dart';

class ItemDetailsScreen extends StatefulWidget {
final ProductDetailsModel data;



  const ItemDetailsScreen({
    super.key,
    required this.data
  });

  @override
  State<ItemDetailsScreen> createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends State<ItemDetailsScreen> {

  static const Color primaryGreen = Color(0xFF43A574);


  bool isLoading = false;
   List<String>  primaryImages =[];
   List<String>  productLevel =[];




  @override
  void initState() {
    super.initState();
    primaryImages  = widget.data.images
        ?.where((e) => e.imageUrl!.isNotEmpty)
        .map((e) => e.imageUrl ?? "")
        .where((url) => url.isNotEmpty)
        .toList() ?? [];

    productLevel  = widget.data.productAttributes
        ?.where((e) => e.attributeName!.isNotEmpty)
        .map((e) => e.attributeName ?? "")
        .toList() ?? [];

    productDetailsRxObj.getProductDetails(widget.data.id);
  }


  // Future<void> _toggleFavourite() async {
  //   // Optimistic update: toggle UI immediately without showing a loader.
  //   final bool previous = isFavourite;
  //   if (!mounted) return;
  //
  //   setState(() {
  //     isFavourite = !isFavourite;
  //   });
  //
  //   try {
  //
  //
  //
  //
  //     log("Toggling favourite → Product ID: ${widget.data.id}, newValue: $isFavourite");
  //
  //     // Get the current product details from the stream to access the image
  //     final model = productDetailsRxObj.dataFetcher.valueOrNull;
  //     final imageUrl = model?.data?.images?.first.imageUrl ?? primaryImages;
  //
  //     final bool success = await favouriteItemApiRxObj.addToFavourite(
  //       productId: widget.data.id,
  //
  //     );
  //
  //     if (!success && mounted) {
  //       // Revert UI and inform user
  //       setState(() {
  //         isFavourite = previous;
  //       });
  //       ToastUtil.showShortToast("Failed to update favourite");
  //     }
  //
  //
  //   } catch (e) {
  //     log("Favourite API Exception: $e");
  //     if (mounted) {
  //       setState(() {
  //         isFavourite = previous;
  //       });
  //     }
  //     ToastUtil.showShortToast("Something went wrong");
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    log("======>>>>>>>>>ItemDetailsScreen - Received ID: ${widget.data.id}");

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2E3227)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Item Details',
          style: TextStyle(color: Color(0xFF2E3227), fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: SvgPicture.asset(
              'assets/icons/shareicon.svg',
              color: const Color(0xFF2E3227),
              width: 20,
              height: 20,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // StreamBuilder listens for product details and updates image/title/price
              StreamBuilder<ProductsDetailsModel?>(
                stream: productDetailsRxObj.dataFetcher.stream,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 100.h),
                        child: const CircularProgressIndicator(color: primaryGreen),
                      ),
                    );
                  }
                  final model = snapshot.data;
                  final data = model?.data;




                  String title = data?.title ?? widget.data.title.toString();
                  String price = data?.price ?? widget.data.price.toString();
                  // Ensure the displayed price is prefixed with a dollar sign if not already present
                  String displayPrice = price.startsWith('\$ ') ? price : '\$${price}';

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildImageSectionWithImages(primaryImages),
                      SizedBox(height: 12.h),
                      _buildTitleSectionWithTitle(title),
                      SizedBox(height: 8.h),
                      _buildPriceSectionWithPrice(displayPrice),
                    ],
                  );
                },
              ),
              SizedBox(height: 12.h),
              SizedBox(height: 8.h),
              _buildTagsSection(),
              SizedBox(height: 16.h),
              _buildEcoSection(),
              SizedBox(height: 16.h),
              _buildDetailsSection(),
              SizedBox(height: 20.h),
              _buildActionButtons(context),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageSectionWithImages(List<String> images) {
    return ImageCarousel(
      imageList: images,
      height: 220.h,
      borderRadius: 14.r,
    );
  }

  // Favourite আইকন + লোডিং + টগল
  Widget _buildTitleSectionWithTitle(String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 6.h),
              Text(
                widget.data.brand.toString(),
                style: TextStyle(color: Colors.grey[600], fontSize: 13.sp),
              ),
            ],
          ),
        ),

        // Favourite Button (optimistic, no loader)
        // GestureDetector(
        //   onTap: _toggleFavourite,
        //   child: Padding(
        //     padding: EdgeInsets.all(8.r),
        //     child: AnimatedSwitcher(
        //       duration: const Duration(milliseconds: 350),
        //       transitionBuilder: (child, animation) {
        //         return ScaleTransition(scale: animation, child: child);
        //       },
        //       child: Icon(
        //         isFavourite ? Icons.favorite : Icons.favorite_border,
        //         key: ValueKey<bool>(isFavourite),
        //         color: isFavourite ? primaryGreen : Colors.grey[600],
        //         size: 30.r,
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildPriceSectionWithPrice(String price) {
    return Text(
      price,
      style: TextStyle(
        color: primaryGreen,
        fontSize: 18.sp,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildTagsSection() {
    return SizedBox(
      height: 30.h,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(productLevel.length, (index) {
            return Padding(
              padding: EdgeInsets.only(right: 10.w),
              child: Container(
                width: 66.w, 
                height: 30.h, 
                padding: EdgeInsets.fromLTRB(8.w, 4.h, 8.w, 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEEAA), 
                  borderRadius: BorderRadius.circular(30.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  productLevel[index].toString(),
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildEcoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Why it’s eco',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 6.h),
        Text
          (
        widget.data.shortDescription.toString()
          ,style: TextStyle(fontSize: 13.sp, height: 1.4, color: Colors.grey[700]),
        ),
      ],
    );
  }

  Widget _buildDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Details',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8.h),
        _buildDetailItem('Ingredients: ', 'Organic shea butter, aloe vera, chamomile extract, jojoba oil'),
        _buildDetailItem('Certification: ', 'Store in a cool, dry place. Apply gently on baby’s skin as needed.'),
        _buildDetailItem('Care Instructions: ', 'Store in a cool, dry place. Apply gently on baby’s skin as needed.'),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => AddToRegistryScreen(
                    imageAsset: primaryImages.first,
                    title: widget.data.title.toString(),
                    price: widget.data.price.toString(),
                    productId: widget.data.id.toString(),
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: primaryGreen),
              padding: EdgeInsets.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
            ),
            child: Text(
              'Add to Registry',
              style: TextStyle(fontSize: 16.sp, color: primaryGreen),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CheckoutScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryGreen,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
            ),
            child: Text(
              'Buy Now',
              style: TextStyle(fontSize: 16.sp, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTag({required String label}) {
    return Container(
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.blueGrey,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(fontSize: 11.sp,color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String title, String content) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$title ',
              style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87, fontSize: 13.sp),
            ),
            TextSpan(
              text: widget.data.longDescriptionMd.toString(),
              style: TextStyle(color: Colors.grey[700], fontSize: 13.sp, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}