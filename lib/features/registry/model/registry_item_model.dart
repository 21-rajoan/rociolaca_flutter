
// Simple registry model used within this feature
import 'package:rociolaca_app_new/assets_helper/app_image.dart';

class RegistryItemModel {
  final String id;
  final String name;
  final String slug;
  final String dob; // mm/dd/yyyy optionally empty
  final DateTime createdAt;
  final int folders;
  final int items;
  final String avatar;

  RegistryItemModel(
      {required this.id,
        required this.name,
        required this.slug,
        required this.dob,
        required this.createdAt,
        this.folders = 0,
        this.items = 0,
        this.avatar = AppImage.avatar_placeholder});
}