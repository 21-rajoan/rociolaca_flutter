import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/helpers/ui_helpers.dart';

class RecommendationItemWidget extends StatelessWidget {
  final String image;
  final String title;
  final String brand;
  final String rating;
  final VoidCallback? onTap;

  const RecommendationItemWidget({
    super.key,
    required this.image,
    required this.title,
    required this.brand,
    required this.rating,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: Colors.grey[200]!),
          color: Colors.white,
        ),
        padding: EdgeInsets.all(10.w),
        child: Row(
          children: [
            Container(
              width: 60.w,
              height: 60.w,
              color: Colors.grey[100],
              child: Image.asset(image, fit: BoxFit.contain),
            ),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
                  UIHelper.verticalSpace(2.h),
                  Text(brand, style: TextStyle(fontSize: 13.sp, color: Colors.black)),
                  UIHelper.verticalSpace(4.h),
                  Row(
                    children: [
                      const Icon(Icons.circle, color: Colors.green, size: 10),
                      UIHelper.horizontalSpace(4.w),
                      Text(rating, style: TextStyle(fontSize: 13.sp, color: Colors.green, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
