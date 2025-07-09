import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textbutton.dart';

class ProfilePicUploadPage extends StatelessWidget {
  const ProfilePicUploadPage({super.key});
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: InkWell(
            borderRadius: BorderRadius.circular(100),
            onTap: () {
              Get.back();
            },
            child: Icon(CupertinoIcons.arrow_left,
                color: dark
                    ? AppColors.backgroundLight
                    : AppColors.backgroundDark),
          ),
          actions: [
            AppTextButton(
                title: 'Skip',
                
                onPressed: () {
                  Get.toNamed(AppRouter.navbar);
                })
          ],
        ),
        body: SafeArea(
            child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Add a profile photo',
                          style:
                              Theme.of(context).primaryTextTheme.headlineMedium,
                        ),
                        SizedBox(height: 20.h),
                        Text(
                          'Make your profile photo stand out by uploading a clear and friendly photo',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w300),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 20.h),
                        Stack(
                          children: [
                            Container(
                                width: 170.w,
                                height: 170.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: dark
                                          ? AppColors.primaryDark
                                          : AppColors.primary,
                                      width: 3),
                                ),
                                child: const CircleAvatar(
                                    backgroundImage: AssetImage(noUser))),
                            Positioned(
                                top: 110.h,
                                right: 10.w,
                                child: Material(
                                  borderRadius: BorderRadius.circular(50.r),
                                  
                                  child: Ink(
                                    width: 60.h,
                                    height: 60.w,
                                    decoration: BoxDecoration(
                                      
                                        shape: BoxShape.circle,
                                        color: dark
                                            ? AppColors.primaryDark
                                            : AppColors.primary),
                                    child: InkWell(
                                      radius: 25.r,
                                      splashColor : dark ? AppColors.greyDark.withOpacity(0.3) : AppColors.greyLight.withOpacity(0.3),
                                      splashFactory: InkRipple.splashFactory,
                                      onTap: (){},
                                      child: Icon(
                                      CupertinoIcons.camera,
                                      size: 36,
                                      color: dark
                                          ? AppColors.backgroundDark
                                          : AppColors.backgroundLight,
                                    ),
                                    )
                                  ),
                                ))
                          ],
                        ),
                        SizedBox(height: 300.h),
                        ActionButton(
                          title: 'Register',
                          onTap: () {
                            Get.toNamed(AppRouter.login);
                          },
                        )
                      ],
                    ),
                  ),
                ))));
  }
}
