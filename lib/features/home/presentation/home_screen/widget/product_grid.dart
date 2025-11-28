
// widget/product_grid.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCard extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String label;
  final String price;
  final String description;
  final VoidCallback ? onTapItem;

  const ProductCard({super.key, 
    required this.imageAsset,
    required this.title,
    required this.label,
    required this.price, required this.description,
    required this.onTapItem
  });

  @override
  Widget build(BuildContext context) {
    final colorMap = _getLabelColors(label);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image + Badge
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8.r),
              topRight: Radius.circular(8.r),
            ),
            child: AspectRatio(
              aspectRatio: 1.05,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(
                      imageAsset,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: Icon(Icons.image, color: Colors.grey[400]),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: colorMap['bg'],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          color: colorMap['text'],
                          fontWeight: FontWeight.bold,
                          fontSize: 10.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 12.h),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          description,
                          style: TextStyle(color: Colors.grey[600], fontSize: 12.sp),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        price,
                        style: const TextStyle(
                          color: Color(0xFF43A574),
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      GestureDetector(
                        onTap: onTapItem,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Color(0xFF43A574),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, Color> _getLabelColors(String label) {
    switch (label.toLowerCase()) {
      case 'bpa-free':
        return {'bg': const Color(0xFFE0F2F1), 'text': const Color(0xFF57AE8E)};
      case 'climate neutral':
        return {'bg': const Color(0xFF292929).withOpacity(0.1), 'text': const Color(0xFF1E88E5)};
      case 'oeko-tex':
        return {'bg': const Color(0xFFFFF3E0), 'text': const Color(0xFFF57C00)};
      case 'gots':
        return {'bg': const Color(0xFFF1EAFE), 'text': const Color(0xFF292929)};
      case 'b corp':
        return {'bg': const Color(0xFFFCE4EC), 'text': const Color(0xFFD81B60)};
      case 'made safe':
        return {'bg': const Color(0xFFE8F5E9), 'text': const Color(0xFF388E3C)};
      default:
        return {'bg': const Color(0xFFE8F5E9), 'text': const Color(0xFF388E3C)};
    }
  }
}
