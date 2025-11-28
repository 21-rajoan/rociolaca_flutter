import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class FilterScreen extends StatefulWidget {
  final ScrollController? scrollController;
  final void Function(Set<String> categories, Set<String> certifications, double maxPrice) onApply;

  const FilterScreen({
    super.key,
    this.scrollController,
    required this.onApply,
  });

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  double _price = 1000;
  final List<String> categories = [
    'Diapers',
    'Skincare',
    'Feeding',
    'Clothing'
  ];
  final List<String> certs = [
    'GOTS',
    'OEKO - TEX',
    'FSC',
    'B Corp',
    'Climate Neutral',
    'MADE SAFE'
  ];
  final Set<String> selectedCategories = {};
  final Set<String> selectedCerts = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text('Filter', style: TextStyle(color: Colors.black87)),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black87),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        controller: widget.scrollController,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8.h),
            _buildDivider(),
            SizedBox(height: 10.h),
            _buildCategorySection(),
            SizedBox(height: 12.h),
            _buildCertificationsSection(),
            SizedBox(height: 12.h),
            _buildPriceSection(),
            SizedBox(height: 8.h),
            _buildDivider(),
            SizedBox(height: 8.h),
            const SizedBox(height: 60), // Space for buttons
          ],
        ),
      ),
      bottomSheet: Container(
        color: Colors.white,
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h + MediaQuery.of(context).padding.bottom),
        child: _buildActionButtons(context),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1.h,
      color: Colors.black.withOpacity(0.12),
      width: double.infinity,
    );
  }

  Widget _buildCategorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category',
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8.h),
        SizedBox(
          height: 48.h,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: categories.map((c) {
                final sel = selectedCategories.contains(c);
                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: ChoiceChip(
                    label: Text(
                      c,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: sel ? Colors.white : Colors.black87,
                      ),
                    ),
                    selected: sel,
                    onSelected: (v) => setState(() => v
                        ? selectedCategories.add(c)
                        : selectedCategories.remove(c)),
                    selectedColor: const Color(0xFF43A574),
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 8.h,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCertificationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Certifications',
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8.h),
        LayoutBuilder(
          builder: (context, constraints) {
            final crossSpacing = 8.w;
            const columns = 4;
            final totalSpacing = crossSpacing * (columns - 1);
            final itemWidth = (constraints.maxWidth - totalSpacing) / columns;
            final itemHeight = 32.h;
            final aspect = itemWidth / itemHeight;

            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: columns,
              mainAxisSpacing: 8.h,
              crossAxisSpacing: crossSpacing,
              padding: EdgeInsets.zero,
              childAspectRatio: aspect,
              children: certs.map((c) {
                final sel = selectedCerts.contains(c);
                return GestureDetector(
                  onTap: () => setState(() =>
                  sel ? selectedCerts.remove(c) : selectedCerts.add(c)),
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: sel
                          ? const Color(0xFF43A574).withOpacity(0.12)
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: sel ? const Color(0xFF43A574) : Colors.transparent,
                      ),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        c,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: sel ? const Color(0xFF43A574) : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildPriceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Price',
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Maximum price', style: TextStyle(fontSize: 13.sp)),
            Text(
              '\$${_price.toInt()}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        Slider(
          value: _price,
          min: 0,
          max: 1000,
          divisions: 100,
          activeColor: const Color(0xFF43A574),
          onChanged: (v) => setState(() => _price = v),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              setState(() {
                selectedCategories.clear();
                selectedCerts.clear();
                _price = 1000;
              });
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF43A574)),
              padding: EdgeInsets.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              'Reset',
              style: TextStyle(
                fontSize: 16.sp,
                color: const Color(0xFF43A574),
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              // Return the selected filters via callback
              widget.onApply(
                Set.from(selectedCategories),
                Set.from(selectedCerts),
                _price,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF43A574),
              padding: EdgeInsets.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              'Apply Filter',
              style: TextStyle(fontSize: 16.sp, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}