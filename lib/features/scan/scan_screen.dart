import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/features/scan/scan_result_details_screen.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen>
    with SingleTickerProviderStateMixin {
  bool _showResult = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    )..repeat();

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showResult = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SizedBox(
                width: 250.w,
                height: 250.w,
                child: Stack(
                  children: [
                    AnimatedBuilder(
                      animation: _animationController,
                      builder: (context, child) {
                        return Positioned(
                          top: _animationController.value * 248.w,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 2.h,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.green.withOpacity(0.7),
                                  blurRadius: 8.0,
                                  spreadRadius: 2.0,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    _buildScannerCorner(Alignment.topLeft),
                    _buildScannerCorner(Alignment.topRight),
                    _buildScannerCorner(Alignment.bottomLeft),
                    _buildScannerCorner(Alignment.bottomRight),
                  ],
                ),
              ),
            ),
            if (_showResult)
              DraggableScrollableSheet(
                initialChildSize: 0.25,
                minChildSize: 0.25,
                maxChildSize: 1.0,
                builder:
                    (BuildContext context, ScrollController scrollController) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24.r),
                        topRight: Radius.circular(24.r),
                      ),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10)
                      ],
                    ),
                    // We pass the scrollController to the details screen so it knows how to scroll
                    child: ScanResultDetailsScreen(
                        scrollController: scrollController),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildScannerCorner(Alignment alignment) {
    final isTop = alignment.y == -1.0;
    final isLeft = alignment.x == -1.0;

    return Align(
      alignment: alignment,
      child: Container(
        width: 30.w,
        height: 30.w,
        decoration: BoxDecoration(
          border: Border(
            top: isTop
                ? const BorderSide(color: Colors.white, width: 4)
                : BorderSide.none,
            bottom: !isTop
                ? const BorderSide(color: Colors.white, width: 4)
                : BorderSide.none,
            left: isLeft
                ? const BorderSide(color: Colors.white, width: 4)
                : BorderSide.none,
            right: !isLeft
                ? const BorderSide(color: Colors.white, width: 4)
                : BorderSide.none,
          ),
        ),
      ),
    );
  }
}
///===============Upper code not remove===============
//
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';
//
// class ScanScreen extends StatefulWidget {
//   const ScanScreen({super.key});
//
//   @override
//   State<ScanScreen> createState() => _ScanScreenState();
// }
//
// class _ScanScreenState extends State<ScanScreen> {
//   final ImagePicker _picker = ImagePicker();
//   bool _isProcessing = false;
//
//   // গ্যালারি থেকে ইমেজ নিয়ে QR স্ক্যান করা
//   Future<void> _pickAndScanQR() async {
//     if (_isProcessing) return;
//     setState(() => _isProcessing = true);
//
//     try {
//       final XFile? pickedFile =
//       await _picker.pickImage(source: ImageSource.gallery);
//
//       if (pickedFile == null) {
//         setState(() => _isProcessing = false);
//         return;
//       }
//
//       final File file = File(pickedFile.path);
//
//       // mobile_scanner দিয়ে ইমেজ ফাইল থেকে QR স্ক্যান
//       final BarcodeCapture? barcode = await MobileScannerController()
//           .analyzeImage(file.path);
//
//       if (barcode != null && barcode.barcodes.isNotEmpty) {
//         final String? code = barcode.barcodes.first.rawValue;
//         if (code != null && code.isNotEmpty) {
//           // কনসোলে প্রিন্ট
//           debugPrint("QR Code থেকে পাওয়া লিংক/টেক্সট: $code");
//
//           // স্ক্রিনে দেখানো
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text("সফল! লিংক: $code"),
//               backgroundColor: Colors.green,
//               duration: const Duration(seconds: 6),
//               action: SnackBarAction(
//                 label: "কপি করুন",
//                 textColor: Colors.white,
//                 onPressed: () {
//                   // Clipboard.setData(ClipboardData(text: code)); // চাইলে যোগ করো
//                 },
//               ),
//             ),
//           );
//
//           // চাইলে এখানে ScanResultDetailsScreen-এ নিয়ে যেতে পারো
//           // Navigator.push(
//           //   context,
//           //   MaterialPageRoute(
//           //     builder: (_) => ScanResultDetailsScreen(result: code),
//           //   ),
//           // );
//         } else {
//           _showError("QR কোড পড়া যায়নি (খালি)");
//         }
//       } else {
//         _showError("এই ছবিতে কোনো QR কোড পাওয়া যায়নি");
//       }
//     } catch (e) {
//       debugPrint("Error: $e");
//       _showError("কিছু একটা ভুল হয়েছে: $e");
//     } finally {
//       setState(() => _isProcessing = false);
//     }
//   }
//
//   void _showError(String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(msg), backgroundColor: Colors.red),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // তোমার পুরানো স্ক্যানার এনিমেশন (যদি রাখতে চাও)
//             Center(
//               child: SizedBox(
//                 width: 250.w,
//                 height: 250.w,
//                 child: Stack(
//                   children: [
//                     // তোমার পুরানো কোড এখানে রাখতে পারো...
//                     _buildScannerCorner(Alignment.topLeft),
//                     _buildScannerCorner(Alignment.topRight),
//                     _buildScannerCorner(Alignment.bottomLeft),
//                     _buildScannerCorner(Alignment.bottomRight),
//                   ],
//                 ),
//               ),
//             ),
//
//             // গ্যালারি বাটন
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: Padding(
//                 padding: EdgeInsets.only(bottom: 60.h),
//                 child: ElevatedButton.icon(
//                   onPressed: _isProcessing ? null : _pickAndScanQR,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 32.w,
//                       vertical: 16.h,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30.r),
//                     ),
//                   ),
//                   icon: _isProcessing
//                       ? SizedBox(
//                     width: 20.w,
//                     height: 20.w,
//                     child: const CircularProgressIndicator(
//                       color: Colors.white,
//                       strokeWidth: 2,
//                     ),
//                   )
//                       : const Icon(Icons.photo_library, color: Colors.white),
//                   label: Text(
//                     _isProcessing ? "স্ক্যান হচ্ছে..." : "গ্যালারি থেকে QR নিন",
//                     style: TextStyle(fontSize: 18.sp, color: Colors.white),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildScannerCorner(Alignment alignment) {
//     final isTop = alignment.y == -1.0;
//     final isLeft = alignment.x == -1.0;
//
//     return Align(
//       alignment: alignment,
//       child: Container(
//         width: 30.w,
//         height: 30.w,
//         decoration: BoxDecoration(
//           border: Border(
//             top: isTop
//                 ? const BorderSide(color: Colors.white, width: 4)
//                 : BorderSide.none,
//             bottom: !isTop
//                 ? const BorderSide(color: Colors.white, width: 4)
//                 : BorderSide.none,
//             left: isLeft
//                 ? const BorderSide(color: Colors.white, width: 4)
//                 : BorderSide.none,
//             right: !isLeft
//                 ? const BorderSide(color: Colors.white, width: 4)
//                 : BorderSide.none,
//           ),
//         ),
//       ),
//     );
//   }
// }
///=========Scan work==============
///
// ///
//
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';
// import 'package:rociolaca_app_new/features/scan/scan_result_details_screen.dart';
//
// class ScanScreen extends StatefulWidget {
//   const ScanScreen({super.key});
//
//   @override
//   State<ScanScreen> createState() => _ScanScreenState();
// }
//
// class _ScanScreenState extends State<ScanScreen>
//     with SingleTickerProviderStateMixin {
//   final ImagePicker _picker = ImagePicker();
//   bool _isProcessing = false;
//   bool _showResult = false;
//   late AnimationController _animationController;
//   late MobileScannerController _cameraController;
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 1800),
//       vsync: this,
//     )..repeat();
//
//     _cameraController = MobileScannerController(
//       formats: [BarcodeFormat.qrCode],
//       autoStart: true,
//     );
//
//     // 3 সেকেন্ড পর রেজাল্ট শো করার লজিক (আপনার পুরানো কোড থেকে)
//     Future.delayed(const Duration(seconds: 3), () {
//       if (mounted) {
//         setState(() {
//           _showResult = true;
//         });
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     _cameraController.dispose();
//     super.dispose();
//   }
//
//   // গ্যালারি থেকে ইমেজ নিয়ে QR স্ক্যান করা
//   Future<void> _pickAndScanQR() async {
//     if (_isProcessing) return;
//     setState(() => _isProcessing = true);
//
//     try {
//       final XFile? pickedFile =
//       await _picker.pickImage(source: ImageSource.gallery);
//
//       if (pickedFile == null) {
//         setState(() => _isProcessing = false);
//         return;
//       }
//
//       final File file = File(pickedFile.path);
//
//       // mobile_scanner দিয়ে ইমেজ ফাইল থেকে QR স্ক্যান
//       final BarcodeCapture? barcode = await MobileScannerController()
//           .analyzeImage(file.path);
//
//       if (barcode != null && barcode.barcodes.isNotEmpty) {
//         final String? code = barcode.barcodes.first.rawValue;
//         if (code != null && code.isNotEmpty) {
//           // কনসোলে প্রিন্ট
//           debugPrint("QR Code থেকে পাওয়া লিংক/টেক্সট: $code");
//
//           // স্ক্রিনে দেখানো
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text("সফল! লিংক: $code"),
//               backgroundColor: Colors.green,
//               duration: const Duration(seconds: 6),
//               action: SnackBarAction(
//                 label: "কপি করুন",
//                 textColor: Colors.white,
//                 onPressed: () {
//                   // Clipboard.setData(ClipboardData(text: code)); // চাইলে যোগ করো
//                 },
//               ),
//             ),
//           );
//         } else {
//           _showError("QR কোড পড়া যায়নি (খালি)");
//         }
//       } else {
//         _showError("এই ছবিতে কোনো QR কোড পাওয়া যায়নি");
//       }
//     } catch (e) {
//       debugPrint("Error: $e");
//       _showError("কিছু একটা ভুল হয়েছে: $e");
//     } finally {
//       setState(() => _isProcessing = false);
//     }
//   }
//
//   void _showError(String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(msg), backgroundColor: Colors.red),
//     );
//   }
//
//   // ক্যামেরা থেকে QR কোড স্ক্যান করার সময় কলব্যাক
//   void _handleBarcodeScan(BarcodeCapture barcode) {
//     if (barcode.barcodes.isNotEmpty) {
//       final String? code = barcode.barcodes.first.rawValue;
//       if (code != null && code.isNotEmpty) {
//         // কনসোলে প্রিন্ট করুন (UI পরিবর্তন করবেন না)
//         debugPrint("QR Code থেকে পাওয়া লিংক/টেক্সট: $code");
//
//         // আপনি চাইলে এখানে অন্য কোনো লজিক যোগ করতে পারেন
//         // কিন্তু UI একই রাখবেন
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // ক্যামেরা ভিউ (পুরো স্ক্রিন জুড়ে কিন্তু ট্রান্সপারেন্ট)
//             Positioned.fill(
//               child: MobileScanner(
//                 controller: _cameraController,
//                 onDetect: _handleBarcodeScan,
//               ),
//             ),
//
//             // স্ক্যানার এনিমেশন ওভারলে (আপনার পুরানো UI)
//             Center(
//               child: SizedBox(
//                 width: 250.w,
//                 height: 250.w,
//                 child: Stack(
//                   children: [
//                     AnimatedBuilder(
//                       animation: _animationController,
//                       builder: (context, child) {
//                         return Positioned(
//                           top: _animationController.value * 248.w,
//                           left: 0,
//                           right: 0,
//                           child: Container(
//                             height: 2.h,
//                             decoration: BoxDecoration(
//                               color: Colors.green,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.green.withOpacity(0.7),
//                                   blurRadius: 8.0,
//                                   spreadRadius: 2.0,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                     _buildScannerCorner(Alignment.topLeft),
//                     _buildScannerCorner(Alignment.topRight),
//                     _buildScannerCorner(Alignment.bottomLeft),
//                     _buildScannerCorner(Alignment.bottomRight),
//                   ],
//                 ),
//               ),
//             ),
//
//             // গ্যালারি বাটন
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: Padding(
//                 padding: EdgeInsets.only(bottom: 60.h),
//                 child: ElevatedButton.icon(
//                   onPressed: _isProcessing ? null : _pickAndScanQR,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 32.w,
//                       vertical: 16.h,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30.r),
//                     ),
//                   ),
//                   icon: _isProcessing
//                       ? SizedBox(
//                     width: 20.w,
//                     height: 20.w,
//                     child: const CircularProgressIndicator(
//                       color: Colors.white,
//                       strokeWidth: 2,
//                     ),
//                   )
//                       : const Icon(Icons.photo_library, color: Colors.white),
//                   label: Text(
//                     _isProcessing ? "স্ক্যান হচ্ছে..." : "গ্যালারি থেকে QR নিন",
//                     style: TextStyle(fontSize: 18.sp, color: Colors.white),
//                   ),
//                 ),
//               ),
//             ),
//
//             // আপনার পুরানো রেজাল্ট শো করার লজিক (যদি প্রয়োজন হয়)
//             if (_showResult)
//               DraggableScrollableSheet(
//                 initialChildSize: 0.25,
//                 minChildSize: 0.25,
//                 maxChildSize: 1.0,
//                 builder:
//                     (BuildContext context, ScrollController scrollController) {
//                   return Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(24.r),
//                         topRight: Radius.circular(24.r),
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                             color: Colors.black.withOpacity(0.2),
//                             blurRadius: 10)
//                       ],
//                     ),
//                     // We pass the scrollController to the details screen so it knows how to scroll
//                     child: ScanResultDetailsScreen(
//                         scrollController: scrollController),
//                   );
//                 },
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildScannerCorner(Alignment alignment) {
//     final isTop = alignment.y == -1.0;
//     final isLeft = alignment.x == -1.0;
//
//     return Align(
//       alignment: alignment,
//       child: Container(
//         width: 30.w,
//         height: 30.w,
//         decoration: BoxDecoration(
//           border: Border(
//             top: isTop
//                 ? const BorderSide(color: Colors.white, width: 4)
//                 : BorderSide.none,
//             bottom: !isTop
//                 ? const BorderSide(color: Colors.white, width: 4)
//                 : BorderSide.none,
//             left: isLeft
//                 ? const BorderSide(color: Colors.white, width: 4)
//                 : BorderSide.none,
//             right: !isLeft
//                 ? const BorderSide(color: Colors.white, width: 4)
//                 : BorderSide.none,
//           ),
//         ),
//       ),
//     );
//   }
// }