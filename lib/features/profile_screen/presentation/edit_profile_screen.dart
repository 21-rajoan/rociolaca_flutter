import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';
import 'package:rociolaca_app_new/features/profile_screen/data/update_profile/update_profile_rx.dart';
import 'package:rxdart/rxdart.dart';

import '../../../networks/api_acess.dart';
import '../model/get_all_data_model.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  String? _gender;
  File? _image;
  String? _dobApiValue; // yyyy-MM-dd for API
  bool _isUpdating = false;

  late final UpdateProfileApiRx updateProfileApiRxObj;

  @override
  void initState() {
    super.initState();

    // Initialize Update Profile API
    updateProfileApiRxObj = UpdateProfileApiRx(
      empty: <String, dynamic>{},
      dataFetcher: BehaviorSubject<Map<String, dynamic>>(),
    );

    // Load profile data on screen open
    _loadProfileData();
  }

  void _loadProfileData() {
    getAllDataApiRxObj.getAllData(); // Triggers loading + API call
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = DateFormat('dd/MM/yyyy').format(picked);
        _dobApiValue = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _showImagePicker() {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () {
                _pickImage(ImageSource.gallery);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () {
                _pickImage(ImageSource.camera);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;
    if (_dobApiValue == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select date of birth")),
      );
      return;
    }

    setState(() => _isUpdating = true);

    final success = await updateProfileApiRxObj.updateProfile(
      name: _fullNameController.text.trim(),
      gender: _gender ?? 'male',
      birthday: _dobApiValue!,
      avatar: _image,
    );

    if (!mounted) return;

    setState(() => _isUpdating = false);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile updated successfully!"), backgroundColor: Colors.green),
      );
      _loadProfileData(); // Re-fetch latest data
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2E3227))),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2E3227)),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: const PreferredSize(preferredSize: Size.fromHeight(1), child: Divider(height: 1)),
      ),
      body: StreamBuilder<GetAllDataModel>(
        stream: getAllDataApiRxObj.dataFetcher.stream,
        builder: (context, snapshot) {
          // Loading State
          if (snapshot.connectionState == ConnectionState.waiting ||
              snapshot.data == getAllDataApiRxObj.empty) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF43A574)),
            );
          }

          // Error State
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 60),
                  const SizedBox(height: 16),
                  const Text("Failed to load profile", style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _loadProfileData,
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF43A574)),
                    child: const Text("Retry", style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
          }

          // Success - Data Loaded
          final user = snapshot.data!.data?.user;
          if (user == null) {
            return const Center(child: Text("No profile data found"));
          }

          // Fill fields only once
          if (_fullNameController.text.isEmpty) {
            _fullNameController.text = user.name ?? '';
            _emailController.text = user.email ?? '';
            _gender = user.gender ?? 'male';

            if (user.birthday != null) {
              final date = DateTime.tryParse(user.birthday.toString());
              if (date != null) {
                _dobController.text = DateFormat('dd/MM/yyyy').format(date);
                _dobApiValue = DateFormat('yyyy-MM-dd').format(date);
              }
            }
          }

          return _buildForm(user);
        },
      ),
    );
  }

  Widget _buildForm(User user) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        children: [
          // Profile Picture
          GestureDetector(
            onTap: _showImagePicker,
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 50.r,
                  backgroundColor: const Color(0xFFF0F0F0),
                  backgroundImage: _image != null
                      ? FileImage(_image!)
                      : (user.avatarUrl != null && user.avatarUrl!.isNotEmpty
                      ? NetworkImage(user.avatarUrl!)
                      : const AssetImage('assets/images/profile_pic.png')) as ImageProvider,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    height: 32.r,
                    width: 32.r,
                    decoration: BoxDecoration(
                      color: const Color(0xFF43A574),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          const Text('Change Photo', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF2E3227))),
          SizedBox(height: 24.h),

          Form(
            key: _formKey,
            child: Column(
              children: [
                _buildTextField('Full Name', 'Enter your full name', _fullNameController),
                SizedBox(height: 16.h),
                _buildTextField('Email Address', 'Enter your email address', _emailController,
                    keyboardType: TextInputType.emailAddress, readOnly: true),
                SizedBox(height: 16.h),
                _buildTextField(
                  'Date of Birth',
                  'Select your date of birth',
                  _dobController,
                  readOnly: true,
                  onTap: () => _selectDate(context),
                  suffixIcon: GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Image.asset('assets/images/calendar1.png', width: 20, height: 20),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                _buildGenderDropdown(),
                SizedBox(height: 32.h),

                CustomButton(
                  text: _isUpdating ? 'Saving...' : 'Save Changes',
                  onPressed: _isUpdating ? () {} : CustomButton.wrap(_updateProfile),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, String hint, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text, bool readOnly = false, VoidCallback? onTap, Widget? suffixIcon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E3227))),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          onTap: onTap,
          keyboardType: keyboardType,
          style: const TextStyle(color: Color(0xFF919191)),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF8C8C8C)),
            filled: true,
            fillColor: const Color(0xFFF3F4F6),
            suffixIcon: suffixIcon,
            contentPadding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 16.w),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: const BorderSide(color: Color(0xFF43A574), width: 2)),
          ),
          validator: (value) => value?.isEmpty ?? true ? 'This field is required' : null,
        ),
      ],
    );
  }

  Widget _buildGenderDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Gender', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E3227))),
        SizedBox(height: 8.h),
        DropdownButtonFormField<String>(
          initialValue: _gender,
          hint: const Text('Select your gender', style: TextStyle(color: Color(0xFF8C8C8C))),
          style: const TextStyle(color: Color(0xFF919191)),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF3F4F6),
            contentPadding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 16.w),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: const BorderSide(color: Color(0xFF43A574), width: 2)),
          ),
          items: ['male', 'female', 'other']
              .map((g) => DropdownMenuItem(value: g, child: Text(g.capitalize())))
              .toList(),
          onChanged: (val) => setState(() => _gender = val),
          validator: (val) => val == null ? 'Please select gender' : null,
        ),
      ],
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    updateProfileApiRxObj.dataFetcher.close();
    super.dispose();
  }
}

// Extension for capitalize
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}