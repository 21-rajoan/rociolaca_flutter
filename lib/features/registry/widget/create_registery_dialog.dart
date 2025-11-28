import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart'; // <-- এটা যোগ করুন যদি না থাকে
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/features/registry/model/registry_item_model.dart';
import 'package:rociolaca_app_new/networks/api_acess.dart';

class CreateRegistryDialog extends StatefulWidget {
  final String? initialName;
  final String? initialDob;
  final String? initialImagePath;

  const CreateRegistryDialog({
    super.key,
    this.initialName,
    this.initialDob,
    this.initialImagePath,
  });

  @override
  State<CreateRegistryDialog> createState() => _CreateRegistryDialogState();

  static Future<RegistryItemModel?> show(
      BuildContext context, {
        String? initialName,
        String? initialDob,
        String? initialImagePath,
      }) {
    return showDialog<RegistryItemModel>(
      context: context,
      barrierDismissible: false,
      builder: (_) => CreateRegistryDialog(
        initialName: initialName,
        initialDob: initialDob,
        initialImagePath: initialImagePath,
      ),
    );
  }
}

class _CreateRegistryDialogState extends State<CreateRegistryDialog> {
  late final TextEditingController nameController;
  late final TextEditingController dobController;
  XFile? pickedImage;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.initialName ?? '');
    dobController = TextEditingController(text: widget.initialDob ?? '');
    if (widget.initialImagePath != null) {
      pickedImage = XFile(widget.initialImagePath!);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    dobController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext ctx) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: ctx,
      initialDate: now,
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      dobController.text =
      '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
    }
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1000,
      maxHeight: 1000,
      imageQuality: 80,
    );
    if (image != null) {
      setState(() {
        pickedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Create New Registry',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Registry Name*'),
                const SizedBox(height: 6),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: 'e.g., Emma Baby, Noah Baby',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text("Baby's Date of Birth (Optional)"),
                const SizedBox(height: 6),
                TextField(
                  controller: dobController,
                  readOnly: true,
                  onTap: () => _pickDate(context),
                  decoration: InputDecoration(
                    hintText: 'yyyy-MM-dd',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    suffixIcon: GestureDetector(
                      onTap: () => _pickDate(context),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Image.asset(
                          AppImage.calendar1,
                          width: 16,
                          height: 16,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Baby Photo*'),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    height: 96,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: pickedImage == null
                          ? const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.photo_camera),
                          SizedBox(height: 6),
                          Text('Upload baby photo',
                              style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF6B6B6B))),
                          SizedBox(height: 4),
                          Text('JPG, PNG • Max 5MB',
                              style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF6B6B6B))),
                        ],
                      )
                          : ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(pickedImage!.path),
                          height: 96,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 140,
                      height: 46,
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.black,
                          side: BorderSide(
                              color: Colors.grey.shade400, width: 2.2),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Cancel',
                            style: TextStyle(fontSize: 16)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 140,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () async {
                          final name = nameController.text.trim();
                          final dob = dobController.text.trim();

                          // Validation: Name required
                          if (name.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Please enter a registry name')),
                            );
                            return;
                          }

                          // Validation: Photo required
                          if (pickedImage == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Please upload a baby photo')),
                            );
                            return;
                          }

                          // Log
                          log('Registry Name: $name');
                          log('Baby DOB: $dob');
                          log('Photo Path: ${pickedImage?.path}');

                          // Prepare MultipartFile
                          MultipartFile? avatarFile;
                          if (pickedImage != null) {
                            avatarFile = await MultipartFile.fromFile(
                              pickedImage!.path,
                              filename: pickedImage!.name,
                            );
                          }

                          try {
                            // API Call
                            bool success = await createRegistryApiRxObj.postCreateRegister(
                              name: name,
                              birthdate: dob,
                              avatar: File(pickedImage!.path),
                            );

                            if (!success) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Failed to create registry')),
                              );
                              return;
                            }

                            // Success: Create local model
                            final item = RegistryItemModel(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              name: name,
                              dob: dob,
                              createdAt: DateTime.now(),
                              folders: 2,
                              items: 10,
                              avatar: pickedImage!.path, slug: "", // Local path
                            );

                            // Close dialog
                            if (mounted) {
                              Navigator.of(context).pop(item);
                            }
                          } catch (e) {
                            log('Error creating registry: $e');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Error: $e')),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF43A574),
                          side: const BorderSide(color: Color(0xFF43A574), width: 2.2),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Create', style: TextStyle(fontSize: 16)),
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
  }
}