import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryChipsList extends StatefulWidget {
  final List<CategoryItem> categories;
  final Function(int index, String name, int id)? onSelected;

  const CategoryChipsList({
    super.key,
    required this.categories,
    this.onSelected,
  });

  @override
  State<CategoryChipsList> createState() => _CategoryChipsListState();
}

class _CategoryChipsListState extends State<CategoryChipsList> {
  int _selectedIndex = 0; // Default to first item (All)

  @override
  void initState() {
    super.initState();
    // Trigger the onSelected callback for "All" when widget initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.categories.isNotEmpty) {
        final firstCategory = widget.categories[0];
        widget.onSelected?.call(0, firstCategory.name, firstCategory.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(right: 8.w),
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, i) => _CategoryChip(
          label: widget.categories[i].name,
          isSelected: _selectedIndex == i,
          onTap: () {
            setState(() {
              _selectedIndex = i;
            });

            final category = widget.categories[i];
            print('Index: $i, Name: ${category.name}, ID: ${category.id}');
            widget.onSelected?.call(i, category.name, category.id);
          },
        ),
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemCount: widget.categories.length,
      ),
    );
  }
}

// Category item model
class CategoryItem {
  final int id;
  final String name;

  CategoryItem({required this.id, required this.name});
}

// _CategoryChip remains the same
class _CategoryChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_CategoryChip> createState() => _CategoryChipState();
}

class _CategoryChipState extends State<_CategoryChip> {
  static const Color primaryGreen = Color(0xFF43A574);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: widget.isSelected ? primaryGreen : const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: widget.isSelected ? primaryGreen : const Color(0xFFEDEDED),
          ),
        ),
        child: Text(
          widget.label,
          style: TextStyle(
            height: 1.2.h,
            fontSize: 13.sp,
            color: widget.isSelected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}