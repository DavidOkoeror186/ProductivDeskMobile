import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/home/views/homescreen.dart';
import 'package:productiv_mobile/features/home/views/notification/notitfication.dart';
import 'package:productiv_mobile/features/home/views/profile/me_page.dart';
import 'package:productiv_mobile/features/home/views/task_screen.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  final appScreens = [
    const Homescreen(),
    const Center(child: Text('Groups')),
    const TaskScreen(),
    const NotitficationPage(),
    const MePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    return Obx(() => Scaffold(
          body: appScreens[navController.selectedIndex.value],
          bottomNavigationBar: Container(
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
                              navController.selectedIndex.value == 0 ? 35 : 30,
                          color: navController.selectedIndex.value == 0
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.secondary,
                        ),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Icon(
                          navController.selectedIndex.value == 1
                              ? Iconsax.people5
                              : Iconsax.people,
                          size:
                              navController.selectedIndex.value == 1 ? 35 : 30,
                          color: navController.selectedIndex.value == 1
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.secondary,
                        ),
                        label: 'Groups',
                      ),
                      NavigationDestination(
                        icon: Icon(
                          navController.selectedIndex.value == 2
                              ? Iconsax.task_square
                              : Iconsax.task,
                          size:
                              navController.selectedIndex.value == 2 ? 35 : 30,
                          color: navController.selectedIndex.value == 2
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.secondary,
                        ),
                        label: 'Tasks',
                      ),
                      NavigationDestination(
                        icon: Icon(
                          navController.selectedIndex.value == 3
                              ? Icons.notifications
                              : Iconsax.notification,
                          size:
                              navController.selectedIndex.value == 3 ? 35 : 30,
                          color: navController.selectedIndex.value == 3
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.secondary,
                        ),
                        label: 'Notifications',
                      ),
                      NavigationDestination(
                        icon: Icon(
                          navController.selectedIndex.value == 4
                              ? CupertinoIcons.person_fill
                              : Iconsax.user,
                          size:
                              navController.selectedIndex.value == 4 ? 35 : 30,
                          color: navController.selectedIndex.value == 4
                              ? dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.secondary,
                        ),
                        label: 'Me',
                      ),
                    ]),
              )),
        ));
  }
}
