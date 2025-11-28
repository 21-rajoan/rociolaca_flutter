import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/helpers/ui_helpers.dart';

class ProductHeaderWidget extends StatelessWidget {
  final String image;
  final String title;
  final String brand;
  final String scoreText;

  const ProductHeaderWidget({
    super.key,
    required this.image,
    required this.title,
    required this.brand,
    required this.scoreText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 90.w,
          height: 100.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: Colors.grey[100],
          ),
          child: Image.asset(image, fit: BoxFit.contain),
        ),
        UIHelper.horizontalSpace(12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black)),
              UIHelper.verticalSpace(4.h),
              Text(brand, style: TextStyle(fontSize: 14.sp, color: Colors.black)),
              UIHelper.verticalSpace(6.h),
              Row(children: [
                const Icon(Icons.circle, color: Colors.green, size: 10),
                UIHelper.horizontalSpace(4.w),
                Text(scoreText,
                    style: TextStyle(
                        fontSize: 13.sp,
                        color: Colors.green,
                        fontWeight: FontWeight.w500)),
              ]),
            ],
          ),
        ),
      ],
    );
  }
}
