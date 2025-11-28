import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/features/home/presentation/item_details_screen/widget/select_folder_sheet.dart';
import 'package:rociolaca_app_new/features/registry/widget/create_registery_dialog.dart';
import 'package:rociolaca_app_new/networks/api_acess.dart';
import '../../../../../assets_helper/app_image.dart';
import 'package:rociolaca_app_new/features/registry/model/get_registry_model_data.dart';

class AddToRegistryScreen extends StatefulWidget {
  final String imageAsset;
  final String title;
  final String price;
  final String productId;

  const AddToRegistryScreen({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.price,
    required this.productId,
  });

  @override
  State<AddToRegistryScreen> createState() => _AddToRegistryScreenState();
}

class _AddToRegistryScreenState extends State<AddToRegistryScreen> {
  int selectedIndex = -1;
  List<Datum> registries = [];

  @override
  void initState() {
    super.initState();
    // Fetch user's registries when opening the sheet
    getRegistryRxObj.getRegistry();
  }

  void _showCreateDialog() async {
    // Use the existing CreateRegistryDialog so creation logic and API are centralized.
    final created = await CreateRegistryDialog.show(context);
    if (!mounted) return;
    if (created != null) {
      // Refresh registries from API and pre-select the newly created one if possible
      await getRegistryRxObj.getRegistry();
      // give stream a moment to update
      Future.delayed(const Duration(milliseconds: 300), () {
        final list = getRegistryRxObj.dataFetcher.valueOrNull?.data ?? [];
        if (list.isNotEmpty) {
          setState(() {
            registries = list;
            selectedIndex = 0;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.of(context).size.height * 0.8;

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
      // constrain the sheet so it can't grow beyond available screen height
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDragHandle(),
            SizedBox(height: 12.h),
            _buildTitle(),
            SizedBox(height: 12.h),
            _buildItemPreview(),
            SizedBox(height: 12.h),
            // Make the registry list take remaining space and be scrollable if needed
            Flexible(child: _buildRegistryList()),
            _buildCreateButton(),
            SizedBox(height: 10.h),
            _buildNextButton(context),
            SizedBox(height: 12.h),
          ],
        ),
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

  Widget _buildTitle() {
    return Text(
      'Select a Registry',
      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
    );
  }

  Widget _buildItemPreview() {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: (widget.imageAsset.startsWith('http') || widget.imageAsset.startsWith('https'))
                ? Image.network(
                    widget.imageAsset,
                    width: 55.w,
                    height: 55.w,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      AppImage.product1,
                      width: 55.w,
                      height: 55.w,
                      fit: BoxFit.cover,
                    ),
                  )
                : Image.asset(
                    widget.imageAsset.isNotEmpty ? widget.imageAsset : AppImage.product1,
                    width: 55.w,
                    height: 55.w,
                    fit: BoxFit.cover,
                  ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                SizedBox(height: 6.h),
                Text(
                  widget.price,
                  style: const TextStyle(
                    color: Color(0xFF43A574),
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegistryList() {
    return StreamBuilder<GetRegistryModel>(
      stream: getRegistryRxObj.dataFetcher,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final items = snapshot.data?.data ?? [];
        if (items.isEmpty) {
          return const SizedBox.shrink();
        }

        // keep local copy for selection and next-step
        registries = items;

        return ListView.separated(
          padding: EdgeInsets.zero,
          itemCount: items.length,
          separatorBuilder: (_, __) => SizedBox(height: 8.h),
          itemBuilder: (context, i) {
            final d = items[i];
            final avatar = d.avatarUrl ?? AppImage.baby1;
            return Container(
              margin: const EdgeInsets.only(bottom: 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: selectedIndex == i
                      ? const Color(0xFF43A574)
                      : Colors.grey.shade300,
                ),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  radius: 18.r,
                  backgroundImage: avatar.startsWith('http')
                      ? NetworkImage(avatar) as ImageProvider
                      : AssetImage(avatar),
                ),
                title: Text(
                  d.name ?? 'Registry',
                  style: TextStyle(fontSize: 13.sp),
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Radio<int>(
                  value: i,
                  groupValue: selectedIndex,
                  activeColor: const Color(0xFF43A574),
                  onChanged: (v) => setState(() => selectedIndex = v ?? -1),
                ),
                onTap: () => setState(() => selectedIndex = i),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCreateButton() {
    return TextButton.icon(
      onPressed: _showCreateDialog,
      icon: const Icon(Icons.add, color: Color(0xFF43A574)),
      label: const Text(
        'Create New Registry',
        style: TextStyle(
          color: Color(0xFF43A574),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildNextButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
            child: ElevatedButton(
          onPressed: selectedIndex == -1
              ? null
              : () {
            Navigator.of(context).pop();
            final selected = registries.isNotEmpty && selectedIndex >= 0 && selectedIndex < registries.length
                ? registries[selectedIndex]
                : null;
            final name = selected?.name ?? '';
            final slug = selected?.slug ?? '';
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) => SelectFolderSheet(
                registryName: name,
                registrySlug: slug,
                productId: widget.productId,
                productTitle: widget.title,
                productImage: widget.imageAsset,
                productPrice: widget.price,
              ),
            );
          },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF43A574),
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        child: Text('Next', style: TextStyle(fontSize: 16.sp)),
      ),
    );
  }
}