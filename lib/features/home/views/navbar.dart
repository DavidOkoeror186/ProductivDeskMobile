import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/group/groups_page.dart';
import 'package:productiv_mobile/features/home/views/homescreen.dart';
import 'package:productiv_mobile/features/auth/profile/account.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class Navbar extends StatefulWidget {
  final bool isDetails;
  const Navbar({super.key,  this.isDetails = false});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {

  final appScreens = [
    const Homescreen(),
    const GroupsPage(),
    const AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: dark ? Brightness.dark : Brightness.light,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarDividerColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarIconBrightness:
            dark ? Brightness.light : Brightness.dark));
    return Obx(() => Scaffold(
          body: appScreens[navController.selectedIndex.value],
          bottomNavigationBar: Container(
            height: 50.h, 
              decoration: BoxDecoration(
                  border: Border(
                      top: BorderSide(
                          color: dark
                              ? Colors.grey.shade800
                              : Colors.grey.shade300,
                          width: 1))),
              child: NavigationBarTheme(
                data: const NavigationBarThemeData(
                  indicatorColor: Colors.transparent,
                 
                ),
                child: NavigationBar(
                    onDestinationSelected: (index) {
                      navController.updateIndex(index);
                    },
                    selectedIndex: navController.selectedIndex.value,
                    backgroundColor: dark
                        ? AppColors.backgroundDark
                        : AppColors.backgroundLight,
                    elevation: 8,
                    destinations: [
                      NavigationDestination(
                        icon: Icon(
                          navController.selectedIndex.value == 0
                              ? MdiIcons.home
                              : MdiIcons.homeOutline,
                          size:
                              navController.selectedIndex.value == 0 ? 30 : 25,
                          color: navController.selectedIndex.value == 0
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.backgroundDark,
                        ),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Icon(
                          navController.selectedIndex.value == 1
                              ? MdiIcons.accountGroup
                              : MdiIcons.accountGroupOutline,
                            
                          size:
                              navController.selectedIndex.value == 1 ? 30 : 25,
                          color: navController.selectedIndex.value == 1
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.backgroundDark,
                        ),
                        label: 'Groups',
                      ),
                      
                      NavigationDestination(
                        icon: Icon(
                          navController.selectedIndex.value == 2
                              ? MdiIcons.account
                              : MdiIcons.accountOutline,
                          size:
                              navController.selectedIndex.value == 2? 30 : 25,
                          color: navController.selectedIndex.value == 2
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.backgroundDark,
                        ),
                        label: 'Account',
                      ),
                    ]),
              )),
        ));
  }
}
