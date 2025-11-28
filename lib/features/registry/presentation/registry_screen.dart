import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rociolaca_app_new/common_widget/custom_app_bar.dart';
import 'package:rociolaca_app_new/features/registry/model/get_registry_model_data.dart';
import 'package:rociolaca_app_new/features/registry/model/registry_item_model.dart';
import 'package:rociolaca_app_new/features/registry/presentation/registry_details_screen.dart';
import 'package:rociolaca_app_new/features/registry/widget/create_registery_dialog.dart';
import 'package:rociolaca_app_new/features/registry/widget/registry_card.dart';
import 'package:rociolaca_app_new/networks/api_acess.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'registry_helpers.dart';
import '../data/registry_folder_get/api.dart';

// 👉 import your new dialog widget here

class RegistryScreen extends StatefulWidget {
  const RegistryScreen({super.key});

  @override
  State<RegistryScreen> createState() => _RegistryScreenState();
}

class _RegistryScreenState extends State<RegistryScreen> {
  // cache for folder/item counts keyed by registry slug
  final Map<String, int> _foldersCount = {};
  final Map<String, int> _itemsCount = {};
  final Set<String> _fetchingSlugs = {};

  Future<void> _fetchCountsForSlug(String? slug) async {
    if (slug == null || slug.isEmpty) return;
    if (_foldersCount.containsKey(slug) || _fetchingSlugs.contains(slug)) return;
    _fetchingSlugs.add(slug);
    try {
      final resp = await RegistryFolderGetApi.instance.registryFolderGet(slug);
      final data = resp.data;
      final fc = data?.folderCount ?? data?.registry?.folderCount ?? 0;
      final pc = data?.productCount ?? 0;
      setState(() {
        _foldersCount[slug] = fc;
        _itemsCount[slug] = pc ?? 0;
      });
    } catch (e) {
      // ignore network errors; leave counts as default
    } finally {
      _fetchingSlugs.remove(slug);
    }
  }
  @override
  void initState() {
    getRegistryRxObj.getRegistry();
    super.initState();
  }

  void _populateDefaultsOrCreate() {
    _openCreateDialog();
  }

  /// ✅ Updated: now uses CreateRegistryDialog
  Future<void> _openCreateDialog() async {
    final created = await CreateRegistryDialog.show(context);
    if (!mounted) return;
    if (created != null) {
      // Optional: refresh registry list or navigate
      // getRegistryRxObj.getRegistry();
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => RegistryDetailScreen(item: created),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: const Text(
          'My Registry',
          style: TextStyle(
            fontFamily: 'DarkerGrotesque',
            fontWeight: FontWeight.w600,
            fontSize: 22,
            height: 1.2,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _openCreateDialog,
            iconSize: 28,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            icon: const Icon(Icons.add, color: Colors.black),
            tooltip: 'Create registry',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: StreamBuilder<GetRegistryModel>(
            stream: getRegistryRxObj.dataFetcher,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Failed to load registries'),
                      ElevatedButton(
                        onPressed: () => getRegistryRxObj.getRegistry(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              final List<Datum> apiItems = snapshot.data?.data ?? [];

              if (apiItems.isEmpty) {
                return _buildEmpty();
              }

              final List<RegistryItemModel> items = [];
              for (final d in apiItems) {
                // trigger background fetch for counts if missing
                _fetchCountsForSlug(d.slug);

                final slug = d.slug ?? '';
                final folderCount = _foldersCount[slug] ?? 0;
                final itemCount = _itemsCount[slug] ?? 0;

                items.add(RegistryItemModel(
                  id: d.id.toString(),
                  name: d.name ?? 'Baby Registry',
                  dob: d.birthdate != null
                      ? '${d.birthdate!.day.toString().padLeft(2, '0')}/${d.birthdate!.month.toString().padLeft(2, '0')}/${d.birthdate!.year}'
                      : '',
                  createdAt: d.birthdate ?? DateTime.now(),
                  folders: folderCount,
                  items: itemCount,
                  avatar: d.avatarUrl ?? AppImage.baby1, slug: d.slug.toString(),
                ));
              }

              return _buildList(items);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 18),
        SvgPicture.asset(
          AppImage.illustration,
          width: 260,
          height: 260,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 12),
        const Text(
          'No Registry Created Yet',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        const Text(
          'Start by creating your first baby registry to organize products and share with family.',
          style: TextStyle(color: Color(0xFF7A7A7A)),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: _populateDefaultsOrCreate,
          icon: const Icon(Icons.add, size: 20, color: Colors.white),
          label: const Text('Create New Registry'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF43A574),
            padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildList(List<RegistryItemModel> items) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = items[index];
        print(item);
        print("hiiiiii");
        return RegistryCard(
          item: item,
          onView: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => RegistryDetailScreen(item: item)),
          ),
          onEdit: () async {
            final edited = await CreateRegistryDialog.show(context,
                initialName: item.name, initialDob: item.dob);
            if (!mounted) return;
            if (edited != null) {
              getRegistryRxObj.getRegistry();
            }
          },
          onShare: () => showShareRegistryDialog(context, item),
          onDelete: () async {
            final confirm = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Delete Registry'),
                content: const Text(
                    'Are you sure you want to delete this registry?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: const Text(
                      'Delete',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            );
            if (!mounted) return;
            if (confirm == true) {
              getRegistryRxObj.getRegistry();
            }
          },
        );
      },
    );
  }
}
