import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/member_action_tile.dart';

class ViewMembers extends StatelessWidget {
  const ViewMembers({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: dark ? Brightness.dark : Brightness.light,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarDividerColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarIconBrightness:
            dark ? Brightness.light : Brightness.dark));
  
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Material(
                  borderRadius: BorderRadius.circular(50.r),
                  color: Colors.transparent,
                  child: Ink(
                    width: 30.w,
                    height: 30.h,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.transparent,
                    ),
                    child: InkWell(
                      radius: 40.r,
                      splashColor: dark
                          ? AppColors.greyDark.withValues(alpha: 0.5)
                          : AppColors.greyLight.withValues(alpha: 0.5),
                      splashFactory: InkSparkle.splashFactory,
                      borderRadius: BorderRadius.circular(50.r),
                      onTap: () {
                        navController.updateIndex(2);
                        Get.back();
                      },
                      child: Center(
                        child: Icon(
                          CupertinoIcons.arrow_left,
                          color: dark
                              ? AppColors.backgroundLight
                              : AppColors.backgroundDark,
                        ),
                      ),
                    ),
                  ),
                ),
                Text(
                  'View Members',
                  style:
                      Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
                            color: dark
                                ? AppColors.backgroundLight
                                : AppColors.backgroundDark,
                          ),
                ),
                SizedBox(
                  width: 30.w,
                )
              ]),
              SizedBox(height: 20.h),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children:  [
                   const MemberActionTile(memberName: 'Blossom Okoeror'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'Chukwurah Praise'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'David Okoeror'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'Miracle Okoeror'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'Emmanuel Ohaegbu'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'JOshua Ohaegbu'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'Daniel Smart'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'Bright Nwankwo'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'Sylvester Ezekiel'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'Wakeel Faruq'),
                   SizedBox(height:30.h),
                   const MemberActionTile(memberName: 'Ahmed Musa'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
