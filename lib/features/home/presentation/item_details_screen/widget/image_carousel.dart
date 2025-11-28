import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImageCarousel extends StatefulWidget {
  final List<String> imageList;
  final double height;
  final double borderRadius;

  const ImageCarousel({
    super.key,
    required this.imageList,
    required this.height,
    required this.borderRadius,
  });

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  late final PageController _controller;
  int _current = 0;
  late final List<String> _images;

  @override
  void initState() {
    super.initState();
    _controller = PageController();

    _images = widget.imageList;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius.r),
      child: SizedBox(
        width: double.infinity,
        height: widget.height,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: _images.length,
              onPageChanged: (v) => setState(() => _current = v),
              itemBuilder: (_, i) => _buildImageSlide(_images[i]),
            ),

            /// Dots Indicator
            Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(_images.length, (i) {
                  final active = i == _current;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    width: active ? 10.w : 8.w,
                    height: active ? 10.w : 8.w,
                    decoration: BoxDecoration(
                      color: active ? const Color(0xFFAEEE3F) : Colors.white70,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white54),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSlide(String url) {
    final isNetwork = url.startsWith("http://") || url.startsWith("https://");

    return SizedBox(
      width: double.infinity,
      height: widget.height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(color: Colors.grey[100]),
          isNetwork
              ? Image.network(
            url,
            fit: BoxFit.contain,
            width: double.infinity,
            height: widget.height,
          )
              : Image.asset(
            url,
            fit: BoxFit.contain,
            width: double.infinity,
            height: widget.height,
          ),
        ],
      ),
    );
  }
}
