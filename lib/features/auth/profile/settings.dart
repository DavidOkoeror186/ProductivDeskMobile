import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/auth/profile/account.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/theme_overlay.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late OverlayEntry themeOverlay;

  void showThemeOVerlay(BuildContext context) {
    final overlay = Overlay.of(context);

    themeOverlay = OverlayEntry(builder: (context) {
      return ThemeOverlay(onClose: () {
        _removeOverlay();
      });
    });
    overlay.insert(themeOverlay);
  }

  void _removeOverlay() {
    themeOverlay.remove();
  }

  @override
  Widget build(BuildContext context) {
    bool isOn = true;
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor:
          dark ? AppColors.backgroundDark : AppColors.backgroundLight,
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
                        navController.updateIndex(2);
                        Get.back();
                      },
                      child: Icon(CupertinoIcons.arrow_left,
                          color: dark
                              ? AppColors.primaryDark
                              : AppColors.primary)),
                  Text(
                    'Settings',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleLarge
                        ?.copyWith(
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary),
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
                              icon: MdiIcons.lockOutline,
                              title: 'Security',
                              subTitle: "Manage your security prferences",
                              onPressed: () {
                                Get.toNamed(AppRouter.security);
                              }),
                          SizedBox(height: 30.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MePageContent(
                                  icon: MdiIcons.bellOutline,
                                  title: 'Notifications',
                                  subTitle: "Enable push notifications",
                                  onPressed: () {
                                    AppSnackbar.show(context, "Coming Soon!");
                                  }),
                              Switch(
                                value: isOn,
                                onChanged: (value) {
                                  setState(() {
                                    isOn = value;
                                  });
                                },
                                thumbColor: dark
                                    ? WidgetStateProperty.all(AppColors.black)
                                    : WidgetStateProperty.all(AppColors.white),
                                activeColor: dark
                                    ? AppColors.primaryDark
                                    : AppColors.primary,
                              ),
                            ],
                          ),
                          SizedBox(height: 30.h),
                          GestureDetector(
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                MePageContent(
                                    icon: MdiIcons.themeLightDark,
                                    title: 'Theme',
                                    subTitle: "Select your preferred theme",
                                    onPressed: () {
                                      showThemeOVerlay(context);
                                    }),
                              ],
                            ),
                          ),
                          SizedBox(height: 30.h),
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
