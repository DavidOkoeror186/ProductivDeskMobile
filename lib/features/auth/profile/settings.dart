import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/home/views/logout.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? AppColors.primaryDark : AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      navController.updateIndex(4);
                      Get.back();
                    },
                    child: Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: AppColors.backgroundLight,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Icon(CupertinoIcons.arrow_left,
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary)),
                  ),
                  Text(
                    'Settings',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleLarge
                        ?.copyWith(
                            color: dark
                                ? AppColors.backgroundDark
                                : AppColors.backgroundLight),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    width: 30.w,
                  )
                ],
              ),
            ),
            SizedBox(height: 40.h),
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                decoration: BoxDecoration(
                  color: dark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.r),
                      topRight: Radius.circular(50.r)),
                ),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 30.w, vertical: 5.h),
                  child: Column(
                    children: [
                      SizedBox(height: 70.h),
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 30.h),
                          MePageContent(
                              icon: Iconsax.lock,
                              title: 'Security',
                              onPressed: () {
                                Get.toNamed(AppRouter.security);
                              }),
                          SizedBox(height: 30.h),
                          MePageContent(
                              icon: Iconsax.call,
                              title: 'Help',
                              onPressed: () {}),
                          SizedBox(height: 30.h),
                          MePageContent(
                              icon: Iconsax.refresh,
                              title: 'Update System',
                              onPressed: () {}),
                          SizedBox(height: 30.h),
                          MePageContent(
                              icon: Iconsax.info_circle,
                              title: 'About',
                              onPressed: () {}),
                          SizedBox(height: 30.h),
                          MePageContent(
                              icon: Iconsax.share,
                              title: 'Invite a friend',
                              onPressed: () {}),
                        ],
                      ))
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
