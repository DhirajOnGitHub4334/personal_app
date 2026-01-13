import 'package:dw/ResponsiveUI/responsive.dart';
import 'package:dw/View/project_screen.dart';
import 'package:dw/View/user_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Constant/assets_img_const.dart';
import '../Constant/string_const.dart';
import '../Utils/common_utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  void clickOnSideNavigationBar(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetsImageConstant.splashBackgroundImg),
          fit: BoxFit.cover,
          opacity: 0.7,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Row(
          children: [
            NavigationRail(
              backgroundColor: Colors.transparent,
              selectedIndex: selectedIndex,
              unselectedIconTheme: const IconThemeData(color: Colors.black),
              selectedIconTheme: const IconThemeData(color: Colors.purple),
              selectedLabelTextStyle: const TextStyle(color: Colors.purple),
              unselectedLabelTextStyle: const TextStyle(color: Colors.black),
              onDestinationSelected: clickOnSideNavigationBar,
              labelType: Responsive.isMobile()
                  ? NavigationRailLabelType.none
                  : NavigationRailLabelType.all,
              destinations: [
                NavigationRailDestination(
                  icon: Icon(Icons.home, size: 20.sp),
                  label: buildCommonText(
                      text: AppStringConstant.home,
                      fontWeight: FontWeight.bold),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.person, size: 20.sp),
                  label: buildCommonText(
                      text: AppStringConstant.project,
                      fontWeight: FontWeight.bold),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.edit_document, size: 20.sp),
                  label: buildCommonText(
                      text: AppStringConstant.resume,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const VerticalDivider(color: Colors.black),
            // Main Content
            Expanded(child: _buildSwitchUI(selectedIndex)),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchUI(int index) {
    switch (index) {
      case 0:
        return const UserHomeScreen();

      case 1:
        return const ProjectScreen();

      default:
        return Center(
          child: buildCommonText(text: "No Page Found"),
        );
    }
  }
}
