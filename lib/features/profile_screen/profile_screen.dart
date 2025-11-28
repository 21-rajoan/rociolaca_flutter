import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rociolaca_app_new/features/auth/presentation/lets_you_in/letsyou_in_screen.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
import 'package:rociolaca_app_new/common_widget/custom_app_bar.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/scan_history_screen.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/edit_profile_screen.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/favorite_items_screen.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/notification_setting_screen.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/change_password_screen.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/orders_screen.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/help_center_screen.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/privacy_policy_screen.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/terms_of_use_screen.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/delete_account_screen.dart';
import 'package:rociolaca_app_new/networks/api_acess.dart';
import 'package:rociolaca_app_new/features/profile_screen/model/get_all_data_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Load profile data when this screen opens
    try {
      getAllDataApiRxObj.getAllData();
    } catch (_) {}
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(
        title: Text(
          'Profile',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF2E3227),
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          children: [
            // Profile Header (uses API data when available)
            StreamBuilder<GetAllDataModel>(
              stream: getAllDataApiRxObj.dataFetcher.stream,
              builder: (context, snapshot) {
                final user = snapshot.data?.data?.user;

                final ImageProvider avatarImage = (user != null && user.avatarUrl != null && user.avatarUrl!.isNotEmpty)
                    ? NetworkImage(user.avatarUrl!)
                    : const AssetImage(AppImage.profile_pic);

                final displayName = user?.name ?? 'Jerome Bell';
                final displayEmail = user?.email ?? 'jeromebell@gmail.com';

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 50.r,
                      backgroundColor: const Color(0xFFF0F0F0),
                      backgroundImage: avatarImage,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      displayName,
                      style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF2E3227)),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      displayEmail,
                      style: TextStyle(
                          fontSize: 15.sp, color: const Color(0xFF2E3227)),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: 24.h),

            // Menu Sections
            _buildMenuContainer(
              [
                _buildMenuItem('Orders', AppIcons.orders,
                    onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const OrdersScreen(),
                          ),
                        ),
                    isDestructive: false)
              ],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [
                _buildMenuItem('Scan History', AppIcons.scanHistory,
                    onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const ScanHistoryScreen(),
                          ),
                        ))
              ],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [
                _buildMenuItem(
                  'Favorite Items',
                  AppIcons.favorite,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const FavoriteItemsScreen())),
                )
              ],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [
                _buildMenuItem(
                  'Edit Profile',
                  AppIcons.editProfile,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const EditProfileScreen(),
                  )),
                )
              ],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [
                _buildMenuItem(
                    'Notification Setting', AppIcons.notificationSetting,
                    onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const NotificationSettingScreen(),
                          ),
                        ))
              ],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [
                _buildMenuItem('Password Change', AppIcons.passwordChange,
                    onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const ChangePasswordScreen(),
                          ),
                        ))
              ],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [_buildMenuItem('Help Center', AppIcons.helpCenter,
                  onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const HelpCenterScreen(),
                        ),
                      ),
                  isDestructive: false)],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [_buildMenuItem('Terms of Use', AppIcons.termsOfUse,
                  onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const TermsOfUseScreen(),
                        ),
                      ),
                  isDestructive: false)],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [_buildMenuItem('Privacy Policy', AppIcons.privacyPolicy,
                  onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PrivacyPolicyScreen(),
                        ),
                      ),
                  isDestructive: false)],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [_buildMenuItem('Delete Account', AppIcons.deleteAccount,
                  onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const DeleteAccountScreen(),
                        ),
                      ),
                  isDestructive: false)],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [
                _buildMenuItem(
                  'App Version',
                  AppIcons.information,
                  trailing: Text(
                    '1.0',
                    style: TextStyle(
                        fontSize: 15.sp, color: const Color(0xFF2E3227)),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            _buildMenuContainer(
              [
                _buildMenuItem(
                  'Logout',
                  AppIcons.logout,
                  isDestructive: true,
                  onTap: () => _showLogoutDialog(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            'Logout',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
              color: const Color(0xFF2E3227),
            ),
          ),
          content: Text(
            'Are you sure you want to log out?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15.sp,
              color: const Color(0xFF595C53),
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actionsPadding: EdgeInsets.only(bottom: 20.h, left: 20.w, right: 20.w),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      side: const BorderSide(color: Color(0xFF43A574)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25.r),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        color: const Color(0xFF43A574),
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      try {
                        // 🔹 Call logout API
                        final success = await logOutApiRxObj.logout();

                        if (success) {
                          if (context.mounted) {
                            Navigator.of(dialogContext).pop(); // Close dialog
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(builder: (_) => const LetsyouInScreen()),
                                  (route) => false,
                            );
                          }
                        } else {
                          // 🔹 API returned false or failed
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Logout failed. Please try again."),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      } catch (e) {
                        // 🔹 Handle any errors
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Error: $e"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF43A574),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25.r),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Logout',
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildMenuContainer(List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: Column(children: items),
    );
  }

  Widget _buildMenuItem(String title, String iconPath,
      {Widget? trailing, bool isDestructive = false, VoidCallback? onTap}) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 12.w),
      leading: ColorFiltered(
        colorFilter: ColorFilter.mode(
          isDestructive ? const Color(0xFFFF3B30) : const Color(0xFF2E3227),
          BlendMode.srcIn,
        ),
        child: SvgPicture.asset(
          iconPath,
          width: 22.w,
          height: 22.w,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15.sp,
          color: isDestructive ? const Color(0xFFFF3B30) : const Color(0xFF2E3227),
        ),
      ),
      trailing: isDestructive
          ? null
          : (trailing ??
              Icon(
                Icons.arrow_forward_ios,
                size: 16.sp,
                color: const Color(0xFF2E3227),
              )),
      onTap: onTap,
    );
  }
}
