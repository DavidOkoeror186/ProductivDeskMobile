
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textbutton.dart';
import 'package:productiv_mobile/widget/textformfield.dart';
import 'package:productiv_mobile/widget/third_party_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: dark ? Brightness.dark : Brightness.light,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark));

    return Scaffold(
        body: SafeArea(
      child: Padding(
          padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 70.h),
          child: SingleChildScrollView(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Text('ProductivDesk',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .headlineLarge
                                ?.copyWith(
                                    fontFamily: 'Righteous',
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary),
                            textAlign: TextAlign.center),
                        SizedBox(height: 18.h),
                        Text(
                          'Task Management App',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w400),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 40.h),
                        Text(
                          'Login to your account',
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25.h),
                   Textformfield(
                    icon: Icon(
                      LucideIcons.mail,
                      color:dark ? AppColors.backgroundDark : AppColors.backgroundLight
                    ),
                    hint: 'Email',
                  ),
                  SizedBox(height: 30.h),
                   Textformfield(
                    icon: Icon(
                      CupertinoIcons.lock_fill,
                      color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
                    ),
                    hint: 'Password',
                  ),
                  SizedBox(height: 3.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      AppTextButton(
                          title: 'Forgot Password?', onPressed: () {}),
                    ],
                  ),
                  SizedBox(height: 30.h),
                   ActionButton(title: 'Login', onTap: (){
                    Get.toNamed(AppRouter.profilePicUpload);
                  }),
                  SizedBox(height: 30.h),
                  Text('- Or Login with -',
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
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: Theme.of(context).primaryTextTheme.labelLarge,
                      ),
                      AppTextButton(
                          title: 'Sign Up',
                          onPressed: () {
                            Get.toNamed(AppRouter.signup1);
                          }),
                    ],
                  )
                ]),
          )),
    ));
  }
}
