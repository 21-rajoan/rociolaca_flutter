// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:rociolaca_app_new/assets_helper/app_color.dart';
// import 'package:rociolaca_app_new/assets_helper/app_image.dart';

// import '../networks/endpoints.dart';

// class CustomNetworkImageWidget extends StatelessWidget {
//   final String urls;
//   const CustomNetworkImageWidget({super.key, required this.urls});

//   @override
//   Widget build(BuildContext context) {
//     return CachedNetworkImage(
//       imageUrl: "$url/$urls",
//       fit: BoxFit.cover,
//       placeholder: (context, url) =>
//           // customShimmer(),
//           Container(
//             color: AppColors.cFFFFFF,
//             child: Image.asset(AppImage.placeholderImage, fit: BoxFit.cover),
//           ),
//       errorWidget: (context, string, url) =>
//           // customShimmer()
//           // Image.asset(Assets.images.placeholderImage.path),
//           Container(
//             color: AppColors.cFFFFFF,
//             child: Image.asset(AppImage.placeholderImage, fit: BoxFit.cover),
//           ),
//     );
//   }
// }
