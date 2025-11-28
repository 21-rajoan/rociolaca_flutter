import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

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
          "Terms of Use",
          style: TextStyle(
            color: Color(0xFF2E3227),
            fontWeight: FontWeight.w600,
          ),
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
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Last Updated: September 2025",
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
            ),
            SizedBox(height: 16.h),
            Text(
              "Welcome to EcoBaby! By using our app, you agree to the following terms:",
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
            ),
            SizedBox(height: 20.h),

            _buildSectionTitle("Use of App"),
            _buildBulletList([
              "You may use this app only for personal and non-commercial purposes.",
              "You agree not to misuse the app, attempt unauthorized access, or disrupt services.",
            ]),

            _buildSectionTitle("Accounts"),
            _buildBulletList([
              "You must provide accurate information when creating an account.",
              "You are responsible for keeping your login credentials secure.",
            ]),

            _buildSectionTitle("Content & Products"),
            _buildBulletList([
              "EcoBaby displays eco-friendly baby products from third-party affiliate partners.",
              "We do not manufacture, sell, or ship these products. All purchases are made directly with the seller's website.",
            ]),

            _buildSectionTitle("Affiliate Links"),
            _buildBulletList([
              "Some products contain affiliate links. EcoBaby may earn a small commission if you make a purchase.",
              "This does not affect the price you pay.",
            ]),

            _buildSectionTitle("Registry & Sharing"),
            _buildBulletList([
              "You may create and share baby registries with friends and family.",
              "You are responsible for the content you add to your registries.",
            ]),

            _buildSectionTitle("Limitation of Liability"),
            _buildBulletList([
              "EcoBaby is not responsible for issues with third-party products, shipping, or transactions.",
              "Use of the app is at your own risk.",
            ]),

            _buildSectionTitle("Changes to Terms"),
            _buildBulletList([
              "We may update these Terms of Use. Continued use means you accept the updated terms.",
            ]),

            SizedBox(height: 24.h), // This was already 24, ensuring it's set as requested.
            Center(
              child: Text(
                "App version 2.5.0",
                style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 15.sp,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF2E3227),
        ),
      ),
    );
  }

  Widget _buildBulletList(List<String> items) {
    return Padding(
      padding: EdgeInsets.only(left: 8.w, bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("• ", style: TextStyle(fontSize: 14.sp)),
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey[700],
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
