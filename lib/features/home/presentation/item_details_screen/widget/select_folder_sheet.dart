import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/screen/home_screen.dart';
import 'package:rociolaca_app_new/networks/api_acess.dart';
import 'package:rociolaca_app_new/features/registry/presentation/folder_item_screen.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';


class SelectFolderSheet extends StatefulWidget {
  final String registryName;
  final String? registrySlug;
  final String productId;
  final String? productTitle;
  final String? productImage;
  final String? productPrice;
  const SelectFolderSheet({super.key, required this.registryName, this.registrySlug, required this.productId, this.productTitle, this.productImage, this.productPrice});

  @override
  State<SelectFolderSheet> createState() => _SelectFolderSheetState();
}

class _SelectFolderSheetState extends State<SelectFolderSheet> {
  int selectedFolder = -1;
  final List<String> folders = [
    'Feeding & Care',
    'Nursery Decor',
    'Baby Essentials'
  ];

  @override
  Widget build(BuildContext context) {
    // if a slug is provided, trigger fetching folders
    if (widget.registrySlug != null && widget.registrySlug!.isNotEmpty) {
      // fire-and-forget: populate the stream with folder data
      registryFolderGetApiRx.registryFolderGet(widget.registrySlug!);
    }
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 12.h,
        bottom: MediaQuery.of(context).viewInsets.bottom + 12.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDragHandle(),
          SizedBox(height: 12.h),
          _buildHeader(context),
          SizedBox(height: 8.h),
          _buildSubtitle(),
          SizedBox(height: 12.h),
          _buildFolderList(),
          SizedBox(height: 12.h),
          _buildAddButton(context),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }

  Widget _buildDragHandle() {
    return Center(
      child: Container(
        width: 40.w,
        height: 4.h,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(2.r),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Select a Folder',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close),
        ),
      ],
    );
  }

  Widget _buildSubtitle() {
    return Text(
      'in "${widget.registryName}"',
      style: TextStyle(color: Colors.grey[600]),
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildFolderList() {
    // If no slug provided, fall back to static list
    if (widget.registrySlug == null || widget.registrySlug!.isEmpty) {
      return Column(
        children: List.generate(folders.length, (i) {
          return Container(
            margin: EdgeInsets.only(bottom: 8.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: ListTile(
              leading: Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F7F1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: SvgPicture.asset(
                  'assets/icons/folder-open.svg',
                  color: const Color(0xFF43A574),
                  width: 20,
                  height: 20,
                ),
              ),
              title: Text(folders[i]),
              trailing: Radio<int>(
                value: i,
                groupValue: selectedFolder,
                onChanged: (v) => setState(() => selectedFolder = v ?? -1),
              ),
              onTap: () => setState(() => selectedFolder = i),
            ),
          );
        }),
      );
    }

    return StreamBuilder(
      stream: registryFolderGetApiRx.dataFetcher.stream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final model = snapshot.data;
        final foldersData = model?.data?.registry?.folder ?? [];

        if (foldersData.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          children: List.generate(foldersData.length, (i) {
            final f = foldersData[i];
            return Container(
              margin: EdgeInsets.only(bottom: 8.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: ListTile(
                leading: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F7F1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: SvgPicture.asset(
                    'assets/icons/folder-open.svg',
                    color: const Color(0xFF43A574),
                    width: 20,
                    height: 20,
                  ),
                ),
                title: Text(f.name ?? ''),
                trailing: Radio<int>(
                  value: i,
                  groupValue: selectedFolder,
                  onChanged: (v) => setState(() => selectedFolder = v ?? -1),
                ),
                onTap: () => setState(() => selectedFolder = i),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: selectedFolder == -1
            ? null
            : () async {
          // If we have a registry slug, try to add product to selected folder via API
          if (widget.registrySlug != null && widget.registrySlug!.isNotEmpty) {
            final model = registryFolderGetApiRx.dataFetcher.valueOrNull;
            final foldersData = model?.data?.registry?.folder ?? [];
            if (selectedFolder < 0 || selectedFolder >= foldersData.length) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a folder')));
              return;
            }

            final folderId = foldersData[selectedFolder].id?.toString() ?? '';
            if (folderId.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid folder selected')));
              return;
            }

            // Call API
            final success = await productAddFolderApiRxObj.addProductToFolder(
              folderId: folderId,
              productIds: [widget.productId],
            );

            if (success) {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Item added to folder'), backgroundColor: Color(0xFF43A574)));

              // Show the folder items screen with the newly added product for immediate feedback.
              final productMap = {
                'id': widget.productId,
                'title': widget.productTitle ?? 'Product',
                'subtitle': '',
                'price': widget.productPrice ?? '',
                'image': widget.productImage ?? AppImage.product1,
              };

              // push after pop to avoid navigator conflicts
              Future.microtask(() {
                final model = registryFolderGetApiRx.dataFetcher.valueOrNull;
                final foldersData = model?.data?.registry?.folder ?? [];
                final folderName = (selectedFolder >=0 && selectedFolder < foldersData.length) ? (foldersData[selectedFolder].name ?? '') : widget.registryName;

                // cache the added product locally so the folder view shows it persistently during this session
                productAddFolderApiRxObj.cacheAdd(folderId, productMap);

                  // Refresh registry list so counts update across screens
                  try {
                    getRegistryRxObj.getRegistry();
                  } catch (_) {}

                Navigator.of(context).push(MaterialPageRoute(builder: (_) => FolderItemsScreen(folderName: folderName, items: [productMap], folderId: folderId)));
              });
            } else {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to add item')));
            }
            return;
          }

          // Fallback behavior: no slug -> preserve previous navigation
          Navigator.of(context).pop();
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF43A574),
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        child: Text('Add Item', style: TextStyle(fontSize: 16.sp)),
      ),
    );
  }
}