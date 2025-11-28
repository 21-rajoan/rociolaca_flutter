import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/helpers/ui_helpers.dart';

class IngredientItemWidget extends StatelessWidget {
  final String name;
  final String riskLevel;
  final Color color;
  final VoidCallback? onTapInfo;

  const IngredientItemWidget({
    super.key,
    required this.name,
    required this.riskLevel,
    required this.color,
    this.onTapInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontSize: 14.sp, color: Colors.black)),
                UIHelper.verticalSpace(4.h),
                Row(
                  children: [
                    Icon(Icons.circle, color: color, size: 10),
                    UIHelper.horizontalSpace(8.w),
                    Text(riskLevel, style: TextStyle(fontSize: 13.sp, color: Colors.black)),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onTapInfo,
            child: Icon(Icons.info_outline, color: Colors.green, size: 18.sp),
          ),
        ],
      ),
    );
  }
}
