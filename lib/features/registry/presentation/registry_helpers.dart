
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/features/registry/model/registry_item_model.dart';


// Future<RegistryItemModel?> showCreateRegistryDialog(BuildContext context) {
//   final nameController = TextEditingController();
//   final dobController = TextEditingController();
//   XFile? pickedImage;
//
//   return showDialog<RegistryItemModel>(
//     context: context,
//     barrierDismissible: false,
//     builder: (ctx) => Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ConstrainedBox(
//           constraints: const BoxConstraints(maxWidth: 360),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text('Create New Registry',
//                         style: TextStyle(fontWeight: FontWeight.w600)),
//                     IconButton(
//                         onPressed: () => Navigator.of(ctx).pop(),
//                         icon: const Icon(Icons.close)),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 const Text('Registry Name*'),
//                 const SizedBox(height: 6),
//                 TextField(
//                   controller: nameController,
//                   decoration: InputDecoration(
//                       hintText: 'e.g., Emma Baby, Noah Baby',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8))),
//                 ),
//                 const SizedBox(height: 12),
//                 const Text("Baby's Date of Birth (Optional)"),
//                 const SizedBox(height: 6),
//                 // DOB field with calendar icon inside the input (suffixIcon). The field
//                 // remains read-only and tapping the field or the icon opens the date picker.
//                 TextField(
//                   controller: dobController,
//                   readOnly: true,
//                   onTap: () async {
//                     final now = DateTime.now();
//                     final picked = await showDatePicker(
//                       context: ctx,
//                       initialDate: now,
//                       firstDate: DateTime(1900),
//                       lastDate: DateTime(now.year + 5),
//                     );
//                     if (picked != null) {
//                       dobController.text =
//                           '${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}/${picked.year}';
//                     }
//                   },
//                   decoration: InputDecoration(
//                     hintText: 'mm/dd/yyyy',
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8)),
//                     suffixIcon: GestureDetector(
//                       onTap: () async {
//                         final now = DateTime.now();
//                         final picked = await showDatePicker(
//                           context: ctx,
//                           initialDate: now,
//                           firstDate: DateTime(1900),
//                           lastDate: DateTime(now.year + 5),
//                         );
//                         if (picked != null) {
//                           dobController.text =
//                               '${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}/${picked.year}';
//                         }
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.only(right: 8.0),
//                         child: Image.asset(AppImage.calendar1,
//                             width: 16, height: 16, fit: BoxFit.contain),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 const Text('Baby Photo*'),
//                 const SizedBox(height: 8),
//                 StatefulBuilder(
//                   builder: (ctx, setStateLocal) {
//                     return GestureDetector(
//                       onTap: () async {
//                         final ImagePicker picker = ImagePicker();
//                         final XFile? image = await picker.pickImage(
//                             source: ImageSource.gallery,
//                             maxWidth: 1000,
//                             maxHeight: 1000,
//                             imageQuality: 80);
//                         if (image != null) {
//                           setStateLocal(() {
//                             pickedImage = image;
//                           });
//                         }
//                       },
//                       child: Container(
//                         height: 96,
//                         decoration: BoxDecoration(
//                             border: Border.all(color: Colors.grey.shade300),
//                             borderRadius: BorderRadius.circular(8)),
//                         child: Center(
//                           child: pickedImage == null
//                               ? const Column(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Icon(Icons.photo_camera),
//                                     SizedBox(height: 6),
//                                     Text('Upload baby photo',
//                                         style: TextStyle(
//                                             fontSize: 13,
//                                             color: Color(0xFF6B6B6B))),
//                                     SizedBox(height: 4),
//                                     Text('JPG, PNG • Max 5MB',
//                                         style: TextStyle(
//                                             fontSize: 11,
//                                             color: Color(0xFF6B6B6B))),
//                                   ],
//                                 )
//                               : ClipRRect(
//                                   borderRadius: BorderRadius.circular(8),
//                                   child: Image.file(File(pickedImage!.path),
//                                       height: 96,
//                                       width: double.infinity,
//                                       fit: BoxFit.cover),
//                                 ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 16),
//                 // Centered, larger Cancel/Create buttons
//                 const SizedBox(height: 8),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     SizedBox(
//                       width: 140,
//                       height: 46,
//                       child: OutlinedButton(
//                         onPressed: () => Navigator.of(ctx).pop(),
//                         style: OutlinedButton.styleFrom(
//                           foregroundColor: Colors.black,
//                           side: BorderSide(
//                               color: Colors.grey.shade400, width: 2.2),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8)),
//                         ),
//                         child: const Text('Cancel',
//                             style: TextStyle(fontSize: 16)),
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//                     SizedBox(
//                       width: 140,
//                       height: 46,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           final name = nameController.text.trim();
//                           final dob = dobController.text.trim();
//
//                           if (name.isEmpty) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                     content:
//                                         Text('Please enter a registry name')));
//                             return;
//                           }
//
//                           log('Registry Name: $name');
//                           log('Baby DOB: $dob');
//                           log('Photo Path: ${pickedImage?.path ?? 'No photo selected'}');
//
//                           // Build a simple RegistryItem and return it via Navigator.pop
//                           // Create new registries with two default folders and 10 items
//                           final avatarPath = pickedImage?.path ?? AppImage.avatar_placeholder;
//                           final item = RegistryItemModel(
//                             id: DateTime.now()
//                                 .millisecondsSinceEpoch
//                                 .toString(),
//                             name: name,
//                             dob: dob,
//                             createdAt: DateTime.now(),
//                             folders: 2,
//                             items: 10,
//                             avatar: avatarPath,
//                           );
//                           Navigator.of(ctx).pop(item);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF43A574),
//                           side: const BorderSide(
//                               color: Color(0xFF43A574), width: 2.2),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8)),
//                         ),
//                         child: const Text('Create',
//                             style: TextStyle(fontSize: 16)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     ),
//   );
// }

// Bottom sheet dialog that shows Link and QR Code share options for a registry
Future<void> showShareRegistryDialog(
    BuildContext context, RegistryItemModel item) async{
  final url = 'https://eco.app/registry/${item.id}';

  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      int selectedIndex = 0; // 0 = Link, 1 = QR
      return StatefulBuilder(builder: (ctx2, setState) {
        return Container(
          margin: const EdgeInsets.only(top: 56),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Share your registry',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.close)),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: const Color(0xFFF7FFF9),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE6F2EA))),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.grey.shade200)),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: item.avatar.startsWith('assets/')
                              ? Image.asset(item.avatar, fit: BoxFit.cover)
                              : Image.file(File(item.avatar),
                                  fit: BoxFit.cover),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                            const SizedBox(height: 4),
                            Text(
                                '${item.folders} folders • ${item.items} items',
                                style: const TextStyle(
                                    color: Color(0xFF9B9B9B), fontSize: 13)),
                            const SizedBox(height: 6),
                            Text(_ageText(item.createdAt),
                                style: const TextStyle(
                                    color: Color(0xFFBDBDBD), fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // ToggleButtons for Link and QR Code
                Container(
                  height: 52,
                  width: double.infinity, // Fills width (335)
                  padding: const EdgeInsets.all(6), // 6px padding
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB), // background color
                    borderRadius: BorderRadius.circular(40), // 40px radius
                    border: Border.all(
                        color: const Color(0xFFE6E6E6),
                        width: 1), // 1px border
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => selectedIndex = 0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: selectedIndex == 0
                                  ? const Color(0xFF43A574)
                                  : null,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Center(
                              child: Text('Link',
                                  style: TextStyle(
                                      color: selectedIndex == 0
                                          ? Colors.white
                                          : Colors.black)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12), // 12px gap
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => selectedIndex = 1),
                          child: Container(
                            decoration: BoxDecoration(
                              color: selectedIndex == 1
                                  ? const Color(0xFF43A574)
                                  : null,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Center(
                              child: Text('QR Code',
                                  style: TextStyle(
                                      color: selectedIndex == 1
                                          ? Colors.white
                                          : Colors.black)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                if (selectedIndex == 0) ...[
                  // Link view
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                              border:
                                  Border.all(color: const Color(0xFFECECEC)),
                              borderRadius: BorderRadius.circular(8)),
                          child: Text(url,
                              style: const TextStyle(
                                  fontSize: 13, color: Color(0xFF6B6B6B))),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: url));
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Link copied')));
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF43A574),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8))),
                        child: const Text('Copy'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Actions row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _shareAction(
                          'assets/icons/share.svg',
                          'Save PNG',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Save PNG')))),
                      _shareAction(
                          'assets/icons/shareicon.svg',
                          'Share',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Share')))),
                      _shareAction(
                          'assets/icons/mail.svg',
                          'Email',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Email')))),
                      _shareAction(
                          'assets/icons/message.svg',
                          'Message',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Message')))),
                      _shareAction(
                          'assets/icons/facebook.svg',
                          'Facebook',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Facebook')))),
                      _shareAction(
                          'assets/icons/whatsapp.svg',
                          'WhatsApp',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('WhatsApp')))),
                    ],
                  ),
                ] else ...[
                  // QR view
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFE6E6E6)),
                        borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      children: [
                        Container(
                          width: 220,
                          height: 220,
                          color: Colors.white,
                          child: Center(
                              child: Image.asset(AppImage.qrCode,
                                  width: 200,
                                  height: 200,
                                  fit: BoxFit.contain)),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                            'Scan to view registry or share this QR code',
                            style: TextStyle(
                                color: Color(0xFF9B9B9B), fontSize: 12)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _shareAction(
                          'assets/icons/share.svg',
                          'Save PNG',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Save PNG')))),
                      _shareAction(
                          'assets/icons/shareicon.svg',
                          'Share',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Share')))),
                      _shareAction(
                          'assets/icons/mail.svg',
                          'Email',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Email')))),
                      _shareAction(
                          'assets/icons/message.svg',
                          'Message',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Message')))),
                      _shareAction(
                          'assets/icons/facebook.svg',
                          'Facebook',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Facebook')))),
                      _shareAction(
                          'assets/icons/whatsapp.svg',
                          'WhatsApp',
                          () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('WhatsApp')))),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      });
    },
  );
}

String _ageText(DateTime createdAt) {
  final diff = DateTime.now().difference(createdAt);
  final months = diff.inDays ~/ 30;
  if (months <= 0) return 'Just now';
  final years = months ~/ 12;
  if (years > 0) {
    return '$years year${years > 1 ? 's' : ''} $months month${months > 1 ? 's' : ''} (old)';
  }
  return '$months month${months > 1 ? 's' : ''} (old)';
}

Widget _shareAction(String svgPath, String label, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ColorFiltered(
          colorFilter:
              const ColorFilter.mode(Color(0xFF43A574), BlendMode.srcIn),
          child: SvgPicture.asset(
            svgPath,
            width: 24,
            height: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(label,
            style: const TextStyle(fontSize: 11, color: Color(0xFF6B6B6B))),
      ],
    ),
  );
}


