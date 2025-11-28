// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
//
// class SearchBarWidget extends StatelessWidget {
//   final String hintText;
//   const SearchBarWidget({super.key, required this.hintText});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//       decoration: BoxDecoration(
//         color: const Color(0xE5ECECEC),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         children: [
//           SvgPicture.asset(AppIcons.searchNormal,
//               width: 20.w, height: 20.h, color: Colors.grey[500]),
//           SizedBox(width: 8.w),
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: hintText,
//                 border: InputBorder.none,
//                 isDense: true,
//               ),
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(right: 8.w),
//             child: SvgPicture.asset(AppIcons.elements,
//                 width: 20.w, height: 20.h, color: Colors.grey[600]),
//           ),
//         ],
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';

import 'filter_screen.dart';          // <-- add this import // (optional, only if you need HomeScreen here)

/// The data that the filter screen returns.
class FilterResult {
  final Set<String> categories;
  final Set<String> certifications;
  final double maxPrice;

  const FilterResult({
    required this.categories,
    required this.certifications,
    required this.maxPrice,
  });

  @override
  String toString() =>
      'cats:$categories  certs:$certifications  price:$maxPrice';
}

class SearchBarWidget extends StatelessWidget {
  final String hintText;

  /// Optional callback – HomeScreen can listen to the applied filter.
  final void Function(FilterResult)? onFilterApplied;

  const SearchBarWidget({
    super.key,
    required this.hintText,
    this.onFilterApplied,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xE5ECECEC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            AppIcons.searchNormal,
            width: 20.w,
            height: 20.h,
            color: Colors.grey[500],
          ),
          SizedBox(width: 8.w),

          // ---------- SEARCH FIELD ----------
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: hintText,
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),

          // ---------- FILTER ICON ----------
          GestureDetector(
            onTap: () async {
              // Open filter as a bottom-sheet and wait for result
              final result = await showModalBottomSheet<FilterResult>(
                context: context,
                isScrollControlled: true, // allows full-height sheet
                backgroundColor: Colors.transparent,
                builder: (_) => const _FilterBottomSheet(),
              );

              // If user pressed “Apply Filter” → notify parent
              if (result != null && onFilterApplied != null) {
                onFilterApplied!(result);
              }
            },
            child: Padding(
              padding: EdgeInsets.only(right: 8.w, left: 8.w),
              child: SvgPicture.asset(
                AppIcons.elements,
                width: 20.w,
                height: 20.h,
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// Private widget that wraps your existing `FilterScreen` inside a
/// `DraggableScrollableSheet` → nice bottom-sheet animation + safe-area.
/// ---------------------------------------------------------------------------
class _FilterBottomSheet extends StatelessWidget {
  const _FilterBottomSheet();

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.92,
      minChildSize: 0.6,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, controller) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: FilterScreen(
          // Pass the scroll controller so the inner ListViews work
          scrollController: controller,
          // The callback that will be called when “Apply Filter” is pressed
          onApply: (categories, certs, price) {
            Navigator.of(context).pop(FilterResult(
              categories: categories,
              certifications: certs,
              maxPrice: price,
            ));
          },
        ),
      ),
    );
  }
}