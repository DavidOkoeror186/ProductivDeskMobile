import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? AppColors.primaryDark : AppColors.primary,
      body: SafeArea(
        child: ListView(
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
                    'My Profile',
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
            SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Stack(
                  children: [
                    Positioned(
                      top: 50.h,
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
                          padding: EdgeInsets.symmetric(
                              horizontal: 30.w, vertical: 5.h),
                          child: Column(
                            children: [
                              SizedBox(height: 30.h),
                              Expanded(
                                  child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Align(
                                    alignment: Alignment.topCenter,
                                    child: CircleAvatar(
                                      radius: 70,
                                      backgroundImage: AssetImage(noUser),
                                    ),
                                  ),
                                  SizedBox(height: 30.h),
                                  Text(
                                    'Name',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleMedium
                                        ?.copyWith(
                                            color: dark
                                                ? AppColors.primaryDark
                                                : AppColors.primary,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(height: 10.h),
                                  const CustomTextField(
                                      hint: 'Enter Task Title'),
                                  SizedBox(height: 30.h),
                                  Text(
                                    'Profession',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleMedium
                                        ?.copyWith(
                                            color: dark
                                                ? AppColors.primaryDark
                                                : AppColors.primary,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(height: 10.h),
                                  const CustomTextField(
                                    hint: 'Enter profession',
                                  ),
                                  SizedBox(height: 30.h),
                                  Text(
                                    'Email',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleMedium
                                        ?.copyWith(
                                            color: dark
                                                ? AppColors.primaryDark
                                                : AppColors.primary,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(height: 10.h),
                                  const CustomTextField(
                                    hint: 'Enter email address',
                                    keyboardType: TextInputType.emailAddress,
                                  ),
                                  SizedBox(height: 30.h),
                                  ActionButton(
                                    onTap: () {
                                      Get.back();
                                    },
                                    title: 'Save',
                                  )
                                ],
                              ))
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                        top: 180.h,
                        right: 150.w,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(50),
                          onTap: () {},
                          child: Container(
                            width: 40.h,
                            height: 40.w,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: dark
                                    ? AppColors.primaryDark
                                    : AppColors.primary),
                            child: Center(
                              child: Icon(
                              CupertinoIcons.camera,
                              size: 26,
                              color: dark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight,
                            ),
                            )
                          ),
                        ))
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
