import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:flutter/services.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textbutton.dart';
import 'package:productiv_mobile/widget/textformfield.dart';
import 'package:productiv_mobile/widget/third_party_button.dart';

class SignUpPage1 extends StatelessWidget {
  const SignUpPage1({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark));
    return Scaffold(
        body: SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 15.w,
          right: 15.w,
          top: 20.h,
        ),
        child: SingleChildScrollView(
            child: Column(children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 15),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color:
                              dark ? AppColors.primaryDark : AppColors.primary,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Icon(LucideIcons.arrowLeft,
                            color: dark ? AppColors.black : AppColors.white)),
                  ),
                ),
                SizedBox(height: 5.h),
                Center(
                    child: Column(children: [
                  Text('ProductivDesk',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .headlineLarge
                          ?.copyWith(
                              fontFamily: 'Righteous',
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary)),
                  SizedBox(
                    height: 18.h,
                  ),
                  Text('Task Management App',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w400)),
                  SizedBox(height: 30.h),
                  Text('Create your account',
                      style: Theme.of(context).primaryTextTheme.titleMedium)
                ])),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Column(
            children: [
              Textformfield(
                icon: Icon(LucideIcons.idCard,
                    color: dark ? AppColors.black : AppColors.white),
                hint: 'First Name',
              ),
              SizedBox(
                height: 20.h,
              ),
              Textformfield(
                  icon: Icon(LucideIcons.idCard,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'Last Name'),
              SizedBox(
                height: 20.h,
              ),
              Textformfield(
                  icon: Icon(LucideIcons.user,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'username'),
              SizedBox(height: 20.h),
              Textformfield(
                  icon: Icon(LucideIcons.mail,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'Email'),
              SizedBox(height: 20.h),
              ActionButton(
                title: 'Continue',
                onTap: () => Get.toNamed(AppRouter.signup2),
              ),
              SizedBox(height: 20.h),
              Text('- Or Register with -',
                  style: Theme.of(context).primaryTextTheme.titleSmall),
              SizedBox(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const ThirdPartyButton(asset: google),
                  const SizedBox(height: 10),
                  ThirdPartyButton(asset: dark ? xDark : xLight),
                  const SizedBox(height: 10),
                  const ThirdPartyButton(asset: facebook),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: Theme.of(context).primaryTextTheme.labelLarge,
                  ),
                  AppTextButton(
                      title: 'Login',
                      onPressed: () {
                        Get.toNamed(AppRouter.login);
                      }),
                ],
              )
            ],
          )
        ])),
      ),
    ));
  }
}
