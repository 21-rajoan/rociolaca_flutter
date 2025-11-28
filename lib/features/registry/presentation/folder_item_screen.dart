import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/common_widget/custom_app_bar.dart';
import 'dart:io';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/networks/endpoints.dart';
import 'package:rociolaca_app_new/networks/api_acess.dart';

// Screen to display items in a folder and allow removing them with a confirmation popup
class FolderItemsScreen extends StatefulWidget {
  final String folderName;
  final List<Map<String, dynamic>> items;
  final String? folderId;

  const FolderItemsScreen({super.key, required this.folderName, required this.items, this.folderId});

  @override
  State<FolderItemsScreen> createState() => _FolderItemsScreenState();
}


class _FolderItemsScreenState extends State<FolderItemsScreen> {
  late List<Map<String, dynamic>> _items;

  @override
  void initState() {
    super.initState();
    // Start with passed items, then merge in any locally cached items for this folder
    _items = List.from(widget.items);
    if (widget.folderId != null && widget.folderId!.isNotEmpty) {
      final cached = productAddFolderApiRxObj.cacheGet(widget.folderId!);
      // merge cached -> prepend new cached items that are not already present by id
      for (final c in cached) {
        final id = c['id']?.toString();
        if (id == null) continue;
        if (!_items.any((e) => e['id']?.toString() == id)) {
          _items.insert(0, c);
        }
      }
    }
  }

  Future<void> _confirmRemove(int index) async {
    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove Item?'),
        content: const Text(
            'Are you sure you want to remove this item from your registry?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('No, Keep It')),
          ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF43A574)),
              child: const Text('Yes, Remove')),
        ],
      ),
    );

    if (res == true) {
      setState(() {
        final removed = _items.removeAt(index);
        // update local cache if this view is backed by a folderId
        if (widget.folderId != null && widget.folderId!.isNotEmpty) {
          final remId = removed['id']?.toString();
          if (remId != null) {
            productAddFolderApiRxObj.cacheRemove(widget.folderId!, remId);
          }
        }
      });
    }
  }

  void _popWithCount() {
    Navigator.of(context).pop(_items.length);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _popWithCount();
        return false;
      },
      child: Scaffold(
        appBar: CustomAppBar(
          backgroundColor: Colors.white,
          leading: IconButton(
              onPressed: _popWithCount,
              icon: const Icon(Icons.arrow_back, color: Colors.black)),
          title: Text(widget.folderName,
              style: const TextStyle(
                  color: Colors.black, fontWeight: FontWeight.w600)),
          actions: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                  color: const Color(0xFFEAF6EE),
                  borderRadius: BorderRadius.circular(20)),
              child: Text('${_items.length} items',
                  style: const TextStyle(
                      color: Color(0xFF2E3227),
                      fontWeight: FontWeight.w600,
                      fontSize: 13)),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: _items.isEmpty
              ? const Center(child: Text('No items in this folder'))
              : GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 260,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12),
            itemCount: _items.length,
            itemBuilder: (context, i) {
              final it = _items[i];
              return Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFECECEC))),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: SizedBox(
                            width: 140,
                            height: 130,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Builder(builder: (context) {
                                final raw = (it['image'] as String?) ?? '';

                                String? normalize(String s) {
                                  if (s.isEmpty) return null;
                                  if (s.startsWith('http') || s.startsWith('https')) return s;
                                  if (s.startsWith('assets/')) return s; // asset path
                                  // if path starts with '/', or doesn't contain protocol, prefix base URL (without /api)
                                  final base = url.replaceAll('/api', '');
                                  if (s.startsWith('/')) return '$base$s';
                                  // if it's a relative uploads path like 'uploads/..'
                                  if (!s.contains('/')) return '$base/$s';
                                  return '$base/$s';
                                }

                                final img = normalize(raw);

                                if (img == null) {
                                  return Image.asset(
                                    AppImage.product1,
                                    width: 140,
                                    height: 130,
                                    fit: BoxFit.cover,
                                  );
                                }

                                if (img.startsWith('assets/')) {
                                  return Image.asset(
                                    img,
                                    width: 140,
                                    height: 130,
                                    fit: BoxFit.cover,
                                  );
                                }

                                // try network first
                                try {
                                  return Image.network(
                                    img,
                                    width: 140,
                                    height: 130,
                                    fit: BoxFit.cover,
                                    errorBuilder: (ctx, err, st) => Image.asset(
                                      AppImage.product1,
                                      width: 140,
                                      height: 130,
                                      fit: BoxFit.cover,
                                    ),
                                  );
                                } catch (_) {
                                  // fallback to file
                                  try {
                                    return Image.file(
                                      File(raw),
                                      width: 140,
                                      height: 130,
                                      fit: BoxFit.cover,
                                    );
                                  } catch (_) {
                                    return Image.asset(
                                      AppImage.product1,
                                      width: 140,
                                      height: 130,
                                      fit: BoxFit.cover,
                                    );
                                  }
                                }
                              }),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          it['title'],
                          style: const TextStyle(fontWeight: FontWeight.w600),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          it['subtitle'],
                          style: const TextStyle(color: Color(0xFF9B9B9B), fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        // price and forward arrow on the same row
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('\$', style: const TextStyle(color: Color(0xFF43A574), fontWeight: FontWeight.w600)),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: Text(
                                      it['price'],
                                      style: const TextStyle(
                                          color: Color(0xFF43A574), fontWeight: FontWeight.w600),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {
                                // placeholder action, could open product detail
                              },
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: const BoxDecoration(
                                    color: Color(0xFF43A574), shape: BoxShape.circle),
                                child: const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 12,
                    top: 10,
                    child: GestureDetector(
                      onTap: () => _confirmRemove(i),
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                        child: const Icon(Icons.close, color: Colors.white, size: 18),
                      ),
                    ),
                  ),

                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
