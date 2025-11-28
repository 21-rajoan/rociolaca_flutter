import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';
import 'package:rociolaca_app_new/features/auth/presentation/lets_you_in/widgets/social_button.dart';
import 'package:rociolaca_app_new/common_widget/custom_text_field.dart';
import 'package:rociolaca_app_new/common_widget/or_divider.dart';
import 'package:rociolaca_app_new/common_widget/email_field.dart';
import 'package:rociolaca_app_new/features/auth/presentation/signup/widgets/agree_terms_section.dart';
import 'package:rociolaca_app_new/features/auth/presentation/verification/email_verification_screen.dart';
import 'package:rociolaca_app_new/features/auth/presentation/signup/widgets/sign_up_header.dart';
import 'package:rociolaca_app_new/features/auth/presentation/signup/widgets/sign_in_text.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _dobController = TextEditingController();
  final _genderController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _gender;
  bool _agree = false;

  OutlineInputBorder _outlineBorder(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: color, width: 1),
      );

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    _genderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double headerHeight = 220;
    const double overlap = 40;
    const horizontalPadding = 20.0;

    return Scaffold(
      backgroundColor: AppColors.c43A574,
      body: Stack(
        children: [
          const SignUpHeader(),
          Positioned(
            left: 20,
            top: 90, // Adjust this value to control vertical position
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                width: 35,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: const Icon(Icons.arrow_back,
                    size: 24, color: Colors.white),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: headerHeight - overlap),
            child: SafeArea(
              top: false,
              bottom: false,
              child: SingleChildScrollView(
                child: Container(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height -
                        (headerHeight - overlap),
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 12,
                          offset: Offset(0, -4)),
                    ],
                  ),
                  padding: const EdgeInsets.fromLTRB(
                      horizontalPadding, 22, horizontalPadding, 30),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Full Name
                        CustomTextField(
                          labelText: 'Full name',
                          controller: _fullNameController,
                          hintText: 'Enter your full name',
                          outlineBorder: _outlineBorder,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your full name';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 14),

                        // Email
                       
                        EmailField(
                          controller: _emailController,
                          outlineBorder: _outlineBorder,
                          hintText: "Enter your email address",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter an email";
                            }
                            if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                                .hasMatch(value)) {
                              return "Please enter a valid email";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 14),

                        // DOB
                        CustomTextField(
                          labelText: 'Date of Birth',
                          controller: _dobController,
                          readOnly: true,
                          onTap: _pickDate,
                          hintText: 'dd/mm/yyyy',
                          outlineBorder: _outlineBorder,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select your date of birth';
                            }
                            return null;
                          },
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: Image.asset(
                              AppImage.calendar1,
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // Gender
                        CustomTextField(
                          labelText: 'Gender',
                          controller: _genderController,
                          readOnly: true,
                          hintText: 'Select gender',
                          outlineBorder: _outlineBorder,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select your gender';
                            }
                            return null;
                          },
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 12.0),
                            child: SizedBox(
                              width: 40, // Give enough width for the dropdown menu
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _gender,
                                  items: ['Male', 'Female', 'Other']
                                      .map((g) => DropdownMenuItem(
                                          value: g, child: Text(g)))
                                      .toList(),
                                  onChanged: (v) => setState(() {
                                    _gender = v;
                                    _genderController.text = v ?? '';
                                  }),
                                  icon: const Icon(Icons.keyboard_arrow_down),
                                  dropdownColor: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  // This prevents the selected item from appearing in the suffix
                                  selectedItemBuilder: (context) => ['Male', 'Female', 'Other'].map((e) => const SizedBox.shrink()).toList(),
                                  hint: const SizedBox.shrink(), // Hides hint in dropdown
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Terms Checkbox
                        AgreeTermsSection(
                          value: _agree,
                          onChanged: (v) {
                            setState(() => _agree = v ?? false);
                          },
                        ),

                        const SizedBox(height: 14),

                        // Sign Up button
                        CustomButton(
                          text: 'Sign Up',
                          onPressed: () async {
                            if (!(_formKey.currentState?.validate() ??
                                false)) {
                              return;
                            }
                            bool success = await registerApiRxObj.register(
                              name: _fullNameController.text.trim(),
                              email: _emailController.text.trim(),
                              gender: _genderController.text.toLowerCase(),
                              birthday: _dobController.text.trim(),
                            );

                            if(success) {
                              ToastUtil.showShortToast("Register ===== Success");
                            } else {
                              ToastUtil.showShortToast("Register ===== Unsuccessful");
                            }

                            final email = _emailController.text.trim();
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (_) =>
                                    EmailVerificationScreen(email: email)));
                          },
                        ),

                        const SizedBox(height: 20),

                        // Divider with text
                        const OrDivider(text: 'Or continue with'),

                        const SizedBox(height: 20),

                        // Google button
                        SocialButton(
                          iconPath: AppIcons.google,
                          label: 'Continue with Google',
                          onTap: () {},
                        ),

                        const SizedBox(height: 12),

                        // Apple button
                        SocialButton(
                          iconPath: AppIcons.apple,
                          label: 'Continue with Apple',
                          onTap: () {},
                        ),

                        const SizedBox(height: 20),

                        // Already have account
                        const Center(child: SignInText()),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Future<void> _pickDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 18),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (date != null) {
      _dobController.text =
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    }
  }
}
