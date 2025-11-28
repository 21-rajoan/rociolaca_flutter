import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/common_widget/custom_app_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rociolaca_app_new/features/registry/model/registry_folder_get_model_data.dart';
import 'package:rociolaca_app_new/features/registry/presentation/folder_item_screen.dart';
import '../../../assets_helper/app_color.dart';
import '../../../helpers/toast.dart';
import '../../../navigation_screen.dart';
import '../../../networks/api_acess.dart';
import '../model/registry_item_model.dart';
import 'registry_helpers.dart';

class RegistryDetailScreen extends StatefulWidget {
  final RegistryItemModel item;

  const RegistryDetailScreen({super.key, required this.item});

  @override
  State<RegistryDetailScreen> createState() => _RegistryDetailScreenState();
}

class _RegistryDetailScreenState extends State<RegistryDetailScreen> {
  List<Map<String, dynamic>> folders = [];
  final nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load folders from API and initialize local folder list using server data + local cache
    _loadFolders();
  }

  Future<void> _loadFolders() async {
    try {
      final model = await registryFolderGetApiRx.registryFolderGet(widget.item.slug);
      final List<Folder> serverFolders = model.data?.registry?.folder ?? [];
      folders = serverFolders.map((f) {
        final fid = f.id?.toString() ?? '';
        final cached = productAddFolderApiRxObj.cacheGet(fid);
        return {
          'name': f.name ?? '',
          'count': cached.length,
        };
      }).toList();
      if (mounted) setState(() {});
    } catch (e) {
      // fallback: no server folders available — initialize empty list
      folders = [];
      if (mounted) setState(() {});
    }
  }

  Future<void> _createFolderApi() async {
    try {
      bool success = await registryFolderCreateApiRxObj.registryFolderCreate(
          id: widget.item.id, name: nameController.text);
      if (success) {
        ToastUtil.showShortToast("Folder Created Successfully");
        if (mounted) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const NavigationScreen()),
            (route) => false,
          );
        }
      } else {
        ToastUtil.showShortToast("Login Unsuccessful");
      }
    } catch (e) {
      ToastUtil.showShortToast("Something went wrong: $e");
    }
  }

  Future<void> _showCreateFolderDialog() async {
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Create New Folder',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.close)),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Folder Name*'),
                const SizedBox(height: 6),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                      hintText: 'e.g., Baby Clothes, Feeding Items',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8))),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.black,
                          side:
                              BorderSide(color: Colors.grey.shade400, width: 2),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          _createFolderApi();
                          Navigator.of(ctx).pop(nameController.text.trim());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF43A574),
                          side: const BorderSide(
                              color: Color(0xFF43A574), width: 2.2),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Create'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (result != null && result.isNotEmpty) {
      setState(() {
        folders.add({'name': result, 'count': 0});
      });
    }
  }

  Future<void> _confirmDeleteFolder(int index) async {
    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Folder'),
        content: const Text(
            'Are you sure you want to delete this folder? This action cannot be undone.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel')),
          ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF3B30)),
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.white),
              )),
        ],
      ),
    );

    if (res == true) {
      setState(() {
        folders.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: SvgPicture.asset('assets/icons/arrow-left.svg',
              width: 20, height: 20),
        ),
        title: Text(widget.item.name.isEmpty ? 'Registry' : widget.item.name,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.w600)),
        actions: [
          IconButton(
            onPressed: () => showShareRegistryDialog(context, widget.item),
            icon: SvgPicture.asset('assets/icons/shareicon.svg',
                width: 20, height: 20),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            StreamBuilder<RegistryFolderGetModelData>(
              stream: registryFolderGetApiRx.dataFetcher,
              builder: (context, snapshot) {
                int count = folders.length;
                if (snapshot.hasData && snapshot.data?.data?.registry?.folder != null) {
                  try {
                    count = snapshot.data!.data!.registry!.folder.length;
                  } catch (_) {
                    // keep fallback
                    count = folders.length;
                  }
                }

                return Text('$count Folders',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600));
              },
            ),
            const SizedBox(height: 12),

            ///=============StreamBuilder section=============================
            Expanded(
              child: StreamBuilder<RegistryFolderGetModelData>(
                stream: registryFolderGetApiRx.dataFetcher,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(color: AppColors.allPrimaryColor),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  }

                  // Proper null safety checks
                  if (!snapshot.hasData ||
                      snapshot.data == null ||
                      snapshot.data!.data == null ) {
                    return const Center(child: Text("No folders available"));
                  }

                  final value = snapshot.data!.data!.registry!.folder;


                  return ListView.builder(
                    itemCount: value.length,
                    itemBuilder: (context, index) {
                      final folder = value[index];
                      final localFolder = folders.length > index
                          ? folders[index]
                          : {'name': folder.name, 'count': 0};

                      return InkWell(
                        onTap: () async {
                          // Prefer cached/real items for the folder (so product images come from added items)
                          List<Map<String, dynamic>> items = [];
                          final fid = folder.id?.toString();
                          if (fid != null && fid.isNotEmpty) {
                            final cached = productAddFolderApiRxObj.cacheGet(fid);
                            if (cached.isNotEmpty) {
                              items = cached;
                            } else {
                              // no cached items — do not show static placeholders; leave empty so FolderItemsScreen shows "No items"
                              items = [];
                            }
                          } else {
                            // fallback for local-only folders (no id): show demo items only if count > 0
                            final itemCount = localFolder['count'] as int? ?? 0;
                            if (itemCount > 0) {
                              const productImages = [
                                AppImage.product1,
                                AppImage.product2,
                                AppImage.product3,
                                AppImage.product4,
                                AppImage.product5,
                                AppImage.product6,
                              ];
                              items = List.generate(
                                itemCount,
                                (i) => {
                                  'id': '${folder.name}_$i',
                                  'title': 'Glass baby bottle',
                                  'subtitle': 'Safe glass with silicon',
                                  'price': '\$22.00',
                                  'image': productImages[i % productImages.length],
                                },
                              );
                            } else {
                              items = [];
                            }
                          }

                          final result = await Navigator.of(context).push<int?>(
                            MaterialPageRoute(
                              builder: (_) => FolderItemsScreen(
                                folderName: folder.name.toString(),
                                items: items,
                                folderId: folder.id?.toString(),
                              ),
                            ),
                          );

                          if (result != null && mounted) {
                            setState(() {
                              // লোকাল folders এর count আপডেট করো
                              if (folders.length > index) {
                                folders[index]['count'] = result;
                              } else {
                                // যদি folders এর সাইজ কম হয়, তাহলে যোগ করো
                                folders.add({'name': folder.name, 'count': result});
                              }
                            });
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFECECEC)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEAF6EE),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/folder-open.svg',
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      folder.name.toString(),
                                      style: const TextStyle(fontWeight: FontWeight.w600),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '${localFolder['count'] ?? 0} items',
                                      style: const TextStyle(
                                        color: Color(0xFF9B9B9B),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuButton<String>(
                                padding: EdgeInsets.zero,
                                icon: const Icon(Icons.more_horiz, color: Color(0xFF6B6B6B)),
                                itemBuilder: (ctx) => <PopupMenuEntry<String>>[
                                  const PopupMenuItem(
                                    value: 'rename',
                                    child: Row(children: [
                                      Icon(Icons.edit, size: 18),
                                      SizedBox(width: 8),
                                      Text('Rename Folder'),
                                    ]),
                                  ),
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Row(children: [
                                      Icon(Icons.delete, size: 18, color: Colors.red),
                                      SizedBox(width: 8),
                                      Text('Delete Folder'),
                                    ]),
                                  ),
                                ],
                                onSelected: (v) {
                                  if (v == 'delete') {
                                    _confirmDeleteFolder(index);
                                  }
                                  // 'rename' intentionally left as a no-op for now
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            ///====Add Button Section=====
            GestureDetector(
              onTap: _showCreateFolderDialog,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                    border: Border.all(
                        color: const Color(0xFFE0E0E0),
                        style: BorderStyle.solid,
                        width: 1),
                    borderRadius: BorderRadius.circular(8)),
                child: const Center(
                    child: Text('+ Add New Folder',
                        style: TextStyle(fontWeight: FontWeight.w600))),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
