import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  // For FAQ expand/collapse
  int? expandedIndex;

  final List<Map<String, String>> faqList = [
    {
      'question': 'How do I create a registry?',
      'answer': 'To create a registry, go to your profile and tap "Create Registry".'
    },
    {
      'question': 'Can I edit or delete items from my registry?',
      'answer': 'Yes. From your registry, tap any item to edit or use the overflow menu to remove it.'
    },
    {
      'question': 'How can I share my registry with others?',
      'answer': 'You can share your registry using the share button available in your registry view.'
    },
    {
      'question': 'What happens if I delete my account?',
      'answer': 'All your data will be permanently deleted and cannot be recovered.'
    },
  ];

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
          "Help Center",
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
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "We’re Here to Support You",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF2E3227),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              "Find quick answers in FAQs or reach out to us directly for personal assistance.",
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 20.h),

            // FAQ section
            Row(
              children: [
                const Icon(Icons.help_outline, color: Colors.black54),
                SizedBox(width: 8.w),
                Text(
                  "Frequently Asked Questions",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF2E3227),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),

            // FAQ List
            ...List.generate(faqList.length, (index) {
              final faq = faqList[index];
              final isExpanded = expandedIndex == index;
              return Container(
                margin: EdgeInsets.only(bottom: 8.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        faq['question']!,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF2E3227),
                        ),
                      ),
                      trailing: Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: const BoxDecoration(
                          color: Color(0xFFF0F0F0),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isExpanded ? Icons.remove : Icons.add,
                          color: const Color(0xFF2E3227),
                          size: 18.sp,
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          expandedIndex = isExpanded ? null : index;
                        });
                      },
                    ),
                    if (isExpanded)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(
                              height: 1,
                              thickness: 1,
                              color: Color(0xFFE0E0E0)),
                          Padding(
                            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
                            child: Text(
                              faq['answer']!,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey[700],
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              );
            }),
            SizedBox(height: 32.h),

            // Contact Section
            Row(
              children: [
                ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                    Color(0xFF2E3227),
                    BlendMode.srcIn,
                  ),
                  child: SvgPicture.asset(AppIcons.mail, width: 22.w, height: 22.w),
                ),
                SizedBox(width: 8.w),
                Text(
                  "Send Us a Message",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF2E3227),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              "If you have any other questions or need further information, feel free to email us below. Our team will respond to you as soon as possible.",
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
            ),
            SizedBox(height: 24.h),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Email address",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF2E3227)),
                ),
                SizedBox(height: 8.h),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Enter your email address",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Your Message",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF2E3227)),
                ),
                SizedBox(height: 8.h),
                TextField(
                  controller: messageController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: "Type your message here...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),

            CustomButton(
              text: 'Send Message',
              onPressed: () async {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Message sent successfully!")),
                );
              },
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
