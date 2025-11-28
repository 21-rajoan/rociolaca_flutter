import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';
import 'package:rociolaca_app_new/common_widget/password_field.dart';
import 'package:rxdart/rxdart.dart';

import '../data/change_password/rx.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  bool _isCurrentObscured = true;
  bool _isNewObscured = true;
  bool _isConfirmObscured = true;

  final TextEditingController _currentController = TextEditingController();
  final TextEditingController _newController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  // Rx Object
  final ChangePasswordRx _changePasswordRx = ChangePasswordRx(
    empty: <String, dynamic>{},
    dataFetcher: BehaviorSubject<Map<String, dynamic>>(),
  );

  bool _isLoading = false;

  OutlineInputBorder _outlineBorder(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.r),
    borderSide: BorderSide(color: color, width: 1),
  );

  Future<void> _changePassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final bool success = await _changePasswordRx.changePassword(
      oldPassword: _currentController.text.trim(),
      newPassword: _newController.text.trim(),
      newPasswordConfirmation: _confirmController.text.trim(),
    );

    setState(() {
      _isLoading = false;
    });

    if (success && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    _changePasswordRx.dataFetcher.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2E3227)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Change Password',
          style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2E3227)),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: Color(0xFFEBEBEB)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Secure Your Account',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2E3227),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Protect your account by updating your password.\nEnter your current password and set a new one to keep your account safe.',
                style: TextStyle(fontSize: 14.sp, color: Colors.grey),
              ),
              SizedBox(height: 24.h),

              // Current Password
              PasswordField(
                label: 'Current Password',
                controller: _currentController,
                obscureText: _isCurrentObscured,
                onToggle: () => setState(() => _isCurrentObscured = !_isCurrentObscured),
                outlineBorder: _outlineBorder,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your current password';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h),

              // New Password
              PasswordField(
                label: 'New Password',
                controller: _newController,
                obscureText: _isNewObscured,
                onToggle: () => setState(() => _isNewObscured = !_isNewObscured),
                outlineBorder: _outlineBorder,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a new password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h),

              // Confirm Password
              PasswordField(
                label: 'Confirm Password',
                controller: _confirmController,
                obscureText: _isConfirmObscured,
                onToggle: () => setState(() => _isConfirmObscured = !_isConfirmObscured),
                outlineBorder: _outlineBorder,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please confirm your new password';
                  }
                  if (value != _newController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30.h),

              // Save Button
              CustomButton(
                text: _isLoading ? "Saving..." : "Save Change",
                onPressed: _isLoading ? () {} : CustomButton.wrap(_changePassword),
              ),
            ],
          ),
        ),
      ),
    );
  }
}