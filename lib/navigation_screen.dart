import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
import 'package:rociolaca_app_new/features/guides/guides_screen.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/screen/home_screen.dart';
import 'package:rociolaca_app_new/features/scan/scan_screen.dart';

import 'features/profile_screen/profile_screen.dart';
import 'features/registry/presentation/registry_screen.dart';


class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _currentIndex = 0;
  static const Color primaryGreen = Color(0xFF43A574);

  final List<Widget> _pages = const [
    HomeScreen(),
    RegistryScreen(),
    ScanScreen(),
    GuidesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isScanScreen = _currentIndex == 2;
    final Color unselectedColor = isScanScreen ? Colors.white70 : Colors.grey;

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(12.w, 16.h, 12.w, 0),
        color: isScanScreen ? Colors.black : Colors.white,
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: isScanScreen ? Colors.black : Colors.white,
          currentIndex: _currentIndex,
          selectedItemColor: primaryGreen,
          unselectedItemColor: unselectedColor,
          showUnselectedLabels: true,
          elevation: 0,
          onTap: (i) => setState(() => _currentIndex = i),
          items: [
            _navItem(AppIcons.home2, "Home", unselectedColor),
            _navItem(AppIcons.additem, "Registry", unselectedColor),
            _navItem(AppIcons.scan, "Scan", unselectedColor),
            _navItem(AppIcons.elements1, "Guides", unselectedColor),
            _navItem(AppIcons.profile, "Profile", unselectedColor),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _navItem(String icon, String label, Color color) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(icon, width: 22.w, height: 22.h, color: color),
      activeIcon: SvgPicture.asset(icon, width: 22.w, height: 22.h, color: primaryGreen),
      label: label,
    );
  }
}
