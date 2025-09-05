import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/group/groups_page.dart';
import 'package:productiv_mobile/features/home/views/homescreen.dart';
import 'package:productiv_mobile/features/home/task_screen/admin/admin_task_screen.dart';
import 'package:productiv_mobile/features/auth/profile/me_page.dart';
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
    const AdminTaskScreen(),
    const MePage(),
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
            height: 60.h, 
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
                  indicatorShape: CircleBorder(),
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
                              ? Iconsax.home5
                              : Iconsax.home_1,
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
                              ? Iconsax.people5
                              : Iconsax.people,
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
                              ? Iconsax.task_square
                              : Iconsax.task,
                          size:
                              navController.selectedIndex.value == 2 ? 30 : 25,
                          color: navController.selectedIndex.value == 2
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.backgroundDark,
                        ),
                        label: 'Tasks',
                      ),
                      // NavigationDestination(
                      //   icon: Icon(
                      //     navController.selectedIndex.value == 3
                      //         ? Icons.notifications
                      //         : Iconsax.notification,
                      //     size:
                      //         navController.selectedIndex.value == 3 ? 30 : 25,
                      //     color: navController.selectedIndex.value == 3
                      //         ? dark
                      //             ? AppColors.primaryDark
                      //             : AppColors.primary
                      //         : dark
                      //             ? AppColors.secondaryDark
                      //             : AppColors.secondary,
                      //   ),
                      //   label: 'Notifications',
                      // ),
                      NavigationDestination(
                        icon: Icon(
                          navController.selectedIndex.value == 4
                              ? CupertinoIcons.person_fill
                              : Iconsax.user,
                          size:
                              navController.selectedIndex.value == 4 ? 30 : 25,
                          color: navController.selectedIndex.value == 4
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.backgroundDark,
                        ),
                        label: 'Me',
                      ),
                    ]),
              )),
        ));
  }
}
