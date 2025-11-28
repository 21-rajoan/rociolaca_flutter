import 'package:flutter/material.dart';
import 'dart:io';
import 'package:rociolaca_app_new/features/registry/model/registry_item_model.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
class RegistryCard extends StatelessWidget {
  final RegistryItemModel item;
  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onShare;
  final VoidCallback onDelete;

  const RegistryCard({super.key,
    required this.item,
    required this.onView,
    required this.onEdit,
    required this.onShare,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final createdDate =
        "${item.createdAt.day.toString().padLeft(2, '0')}/${item.createdAt.month.toString().padLeft(2, '0')}/${item.createdAt.year}";

    String ageText = '';
    if (item.dob.isNotEmpty) {
      try {
        final parts = item.dob
            .split(RegExp(r'[^0-9]'))
            .where((s) => s.isNotEmpty)
            .toList();
        if (parts.length >= 3) {
          final birth = DateTime(
              int.parse(parts[2]), int.parse(parts[0]), int.parse(parts[1]));
          final now = DateTime.now();
          final years = now.year -
              birth.year -
              ((now.month < birth.month ||
                  (now.month == birth.month && now.day < birth.day))
                  ? 1
                  : 0);
          final months =
              (now.month - birth.month - (now.day < birth.day ? 1 : 0) + 12) %
                  12;
          ageText = '$years years $months month (old)';
        }
      } catch (_) {
        ageText = '';
      }
    }

    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2)),
            ],
            border: Border.all(color: const Color(0xFFECECEC)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Transform.translate(
                offset: const Offset(0, -8),
                child: CircleAvatar(
                  radius: 24,
                  backgroundImage: _getImageProvider(item.avatar),
                  backgroundColor: Colors.grey[100],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 16)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text('${item.folders} folders',
                            style: const TextStyle(
                                color: Color(0xFF9B9B9B), fontSize: 13)),
                        const SizedBox(width: 8),
                        const Text('•',
                            style: TextStyle(color: Color(0xFF9B9B9B))),
                        const SizedBox(width: 8),
                        Text('${item.items} items',
                            style: const TextStyle(
                                color: Colors.black, fontSize: 13)),
                      ],
                    ),
                    if (ageText.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(ageText,
                          style: const TextStyle(
                              color: Color(0xFF9B9B9B), fontSize: 12)),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Image.asset(AppImage.calendar1,
                            width: 14, height: 14, fit: BoxFit.contain),
                        const SizedBox(width: 6),
                        Text('Created $createdDate',
                            style: const TextStyle(
                                color: Color(0xFF9B9B9B), fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(top: 68.0),
                child: InkWell(
                  onTap: onView,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('View Registry',
                          style: TextStyle(
                              color: Color(0xFF43A574),
                              fontWeight: FontWeight.w600)),
                      SizedBox(width: 8),
                      Icon(Icons.chevron_right,
                          size: 24, color: Color(0xFF43A574)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 6,
          top: 18,
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                  color: Colors.grey[100], shape: BoxShape.circle),
              child: PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.more_horiz, color: Color(0xFF6B6B6B)),
                itemBuilder: (context) => <PopupMenuEntry<String>>[
                  const PopupMenuItem<String>(
                    value: 'edit',
                    child: Row(children: [
                      Icon(Icons.edit, size: 18),
                      SizedBox(width: 8),
                      Text('Edit Registry')
                    ]),
                  ),
                  const PopupMenuItem<String>(
                    value: 'share',
                    child: Row(children: [
                      Icon(Icons.share, size: 18),
                      SizedBox(width: 8),
                      Text('Share your Registry')
                    ]),
                  ),
                  const PopupMenuItem<String>(
                    value: 'delete',
                    child: Row(children: [
                      Icon(Icons.delete, size: 18, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Delete Registry')
                    ]),
                  ),
                ],
                onSelected: (v) {
                  switch (v) {
                    case 'edit':
                      onEdit();
                      break;
                    case 'share':
                      onShare();
                      break;
                    case 'delete':
                      onDelete();
                      break;
                  }
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  ImageProvider _getImageProvider(String path) {
    if (path.startsWith('http') || path.startsWith('https')) {
      return NetworkImage(path);
    } else if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }
}