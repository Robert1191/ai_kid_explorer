import 'package:ai_kids_explorer/UI/Pages/home_page.dart';
import 'package:ai_kids_explorer/UI/Pages/explore_page.dart';
import 'package:ai_kids_explorer/UI/Pages/camera_page.dart';
import 'package:ai_kids_explorer/UI/Pages/progress_page.dart';
import 'package:ai_kids_explorer/UI/Pages/profile_page.dart';
import 'package:ai_kids_explorer/shared_parameters.dart';
import 'package:flutter/material.dart';

class AppNavigationBar extends StatefulWidget {
  const AppNavigationBar({super.key});

  @override
  State<AppNavigationBar> createState() => _AppNavigationBarState();
}

class _AppNavigationBarState extends State<AppNavigationBar> {
  int selectedIndex =
      0; // Track the selected index -> default to 0 (first item)

  final List<Widget> pages = const [
    HomePage(),
    ExplorePage(),
    CameraPage(),
    ProgressPage(),
    ProfilePage(),
  ];

  void setSelectIndex(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: pages[selectedIndex],
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Material(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            clipBehavior: Clip.antiAlias,
            child: BottomNavigationBar(
              currentIndex: selectedIndex,
              type: BottomNavigationBarType.fixed,
              iconSize: 30,
              backgroundColor: AppColours.themeColor,
              selectedItemColor: AppColours.greenColor,
              unselectedItemColor: AppColours.textColor,
              selectedFontSize: 10,
              unselectedFontSize: 10,
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedIconTheme: const IconThemeData(size: 24),
              unselectedIconTheme: const IconThemeData(size: 24),
              onTap: setSelectIndex,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search_rounded),
                  label: 'Explore',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.camera_alt_rounded),
                  label: 'Camera',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.bar_chart_rounded),
                  label: 'Progress',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.child_care_rounded),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
