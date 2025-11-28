import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
          "Privacy Policy",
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
              "Privacy Statement",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF2E3227),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              "Last Updated: September 2025",
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
            ),
            SizedBox(height: 16.h),
            Text(
              "At EcoBaby, we respect your privacy. This policy explains how we collect, use, and protect your data.",
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
            ),
            SizedBox(height: 20.h),

            _buildSectionTitle("Information We Collect"),
            _buildBulletList([
              "Account details: name, email, profile photo.",
              "Usage data: how you interact with the app.",
              "Registry details and saved items you choose to add.",
            ]),

            _buildSectionTitle("How We Use Your Information"),
            _buildBulletList([
              "To create and manage your account.",
              "To improve app features and provide personalized experiences.",
              "To send important updates, notifications, or reminders (if enabled).",
            ]),

            _buildSectionTitle("Affiliate Links"),
            _buildBulletList([
              "When you click “Buy Now,” you may be redirected to a third-party site.",
              "These sites may collect information in line with their own privacy policies.",
            ]),

            _buildSectionTitle("Data Sharing"),
            _buildBulletList([
              "We do not sell your personal information.",
              "Your data may be shared only with:",
              "• Service providers (for bookings)",
              "• Third-party services used for payments or analytics (with strict confidentiality).",
            ]),

            _buildSectionTitle("Your Rights"),
            _buildBulletList([
              "You can update or delete your account information anytime.",
              "You may opt out of notifications through the settings screen.",
            ]),

            _buildSectionTitle("Policy Updates"),
            _buildBulletList([
              "We may update this Privacy Policy from time to time.",
              "Changes will be reflected in the app.",
            ]),

            SizedBox(height: 26.h),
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
