import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';

class NotificationSettingScreen extends StatefulWidget {
  const NotificationSettingScreen({super.key});

  @override
  State<NotificationSettingScreen> createState() =>
      _NotificationSettingScreenState();
}

class _NotificationSettingScreenState extends State<NotificationSettingScreen> {
  bool _isEnabled = true;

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
          'Notification Setting',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF2E3227),
          ),
        ),
        centerTitle: false,
        titleSpacing: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: Color(0xFFEBEBEB)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manage your alerts',
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2E3227)),
            ),
            SizedBox(height: 4.h),
            Text(
              'Turn notifications on or off anytime',
              style: TextStyle(fontSize: 13.sp, color: Colors.grey),
            ),
            SizedBox(height: 20.h),
            Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFECECEC)),
                borderRadius: BorderRadius.circular(12.r),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isEnabled
                              ? 'Push Notifications Enabled'
                              : 'Push Notifications Disabled',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp,
                            color: const Color(0xFF2E3227),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          _isEnabled
                              ? "You'll get updates and reminders from the app"
                              : "You won't get any updates or reminders.",
                          style: TextStyle(fontSize: 13.sp, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  FlutterSwitch(
                    width: 55.0,
                    height: 30.0,
                    toggleSize: 25.0,
                    padding: 2.0,
                    value: _isEnabled,
                    activeColor: const Color(0xFF43A574),
                    onToggle: (val) {
                      setState(() => _isEnabled = val);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFECECEC)),
                borderRadius: BorderRadius.circular(12.r),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.notifications_outlined,
                    color: _isEnabled ? Colors.green : Colors.red,
                    size: 22.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      _isEnabled
                          ? 'Notifications enabled ✅'
                          : 'Notifications are off ❌',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF2E3227),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
