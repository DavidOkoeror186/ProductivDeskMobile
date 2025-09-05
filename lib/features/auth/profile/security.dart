import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confimrPasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? AppColors.primaryDark : AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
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
                    'Security',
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
                height: double.infinity,
                decoration: BoxDecoration(
                  color: dark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.r),
                      topRight: Radius.circular(50.r)),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                      bottom: 30.h, left: 30.w, right: 30.w, top: 100.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Password',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleLarge
                              ?.copyWith(
                                  color: dark
                                      ? AppColors.primaryDark
                                      : AppColors.primary)),
                      SizedBox(height: 10.h),
                      Textformfield(
                        icon: Icon(CupertinoIcons.lock_fill,
                            color: dark
                                ? AppColors.backgroundDark
                                : AppColors.backgroundLight),
                        hint: 'Current password',
                        controller: _currentPasswordController,
                      ),
                      SizedBox(height: 20.h),
                      Textformfield(
                        icon: Icon(CupertinoIcons.lock_fill,
                            color: dark
                                ? AppColors.backgroundDark
                                : AppColors.backgroundLight),
                        hint: 'New password',
                        controller: _newPasswordController,
                      ),
                      SizedBox(height: 20.h),
                      Textformfield(
                        icon: Icon(CupertinoIcons.lock_fill,
                            color: dark
                                ? AppColors.backgroundDark
                                : AppColors.backgroundLight),
                        hint: 'Confirm password',
                        controller: _confimrPasswordController,
                      ),
                      SizedBox(height: 30.h),
                      ActionButton(
                        onTap: () {},
                        title: 'Save',
                      )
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
