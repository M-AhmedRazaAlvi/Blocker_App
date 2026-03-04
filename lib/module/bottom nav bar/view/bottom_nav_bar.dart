import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/block%20list/view/block_list_view.dart';
import 'package:pblocker/module/bottom%20nav%20bar/controller/bottom_nav_bar_cont.dart';
import 'package:pblocker/module/home/view/home_view.dart';
import 'package:pblocker/module/premium/view/premium_view.dart';
import 'package:pblocker/module/setting/view/setting_view.dart';

class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key, this.index = 0});

  final int index;
  final BottomNavBarCont cont = Get.put(BottomNavBarCont());
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> pages = [
    HomeView(),
    BlockListView(),
    PremiumView(),
    SettingView(),
  ];

  @override
  Widget build(BuildContext context) {
    cont.selectedIndex.value = index;

    return Obx(
      () => Scaffold(
        key: scaffoldKey,
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    'PBlocker Menu',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Column(children: List.generate(4, (index) => _drawerItem(index))),
            ],
          ),
        ),
        body: pages[cont.selectedIndex.value],
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                gradient: AppColor.primaryGradient,
                borderRadius: BorderRadius.circular(35.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(4, (index) => _navItem(index)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index) {
    String icon;
    String label;

    switch (index) {
      case 0:
        icon = AppImage.blocking;
        label = 'Blocking';
        break;
      case 1:
        icon = AppImage.blocklist;
        label = 'Block list';
        break;
      case 2:
        icon = AppImage.premiumicon;
        label = 'Premium';
        break;
      case 3:
        icon = AppImage.setting;
        label = 'Settings';
        break;
      default:
        icon = AppImage.logo;
        label = 'Home';
    }

    bool isSelected = cont.selectedIndex.value == index;

    return InkWell(
      onTap: () => cont.selectedIndex.value = index,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              icon,
              height: 24.0.h,
              width: 24.0.w,
              color: isSelected
                  ? AppColor.white
                  : AppColor.grey9D9.withValues(alpha: 0.5),
            ),
            AppSpacing.height05,
            AppText(
              text: label,
              color: isSelected
                  ? AppColor.white
                  : AppColor.grey9D9.withValues(alpha: 0.5),
              style: AppFontSize.size11W500(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(int index) {
    String icon;
    String label;

    switch (index) {
      case 0:
        icon = AppImage.blocking;
        label = 'Blocking';
        break;
      case 1:
        icon = AppImage.blocklist;
        label = 'Block list';
        break;
      case 2:
        icon = AppImage.premiumicon;
        label = 'Premium';
        break;
      case 3:
        icon = AppImage.setting;
        label = 'Settings';
        break;
      default:
        icon = AppImage.logo;
        label = 'Home';
    }
    return InkWell(
      onTap: () {
        Get.back();
        cont.selectedIndex.value = index;
      },
      borderRadius: BorderRadius.circular(12),
      child: ListTile(
        leading: Container(
          width: 40.0.w,
          height: 40.0.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            gradient: AppColor.primaryGradient,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              icon,
              width: 40.0.w,
              height: 40.0.h,
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: AppText(text: label, style: AppFontSize.size20W500()),
      ),
    );
  }
}
