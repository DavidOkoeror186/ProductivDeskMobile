import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/auth/controllers/onboarding_controller.dart';
import 'package:productiv_mobile/features/auth/onboarding/widgets/onboarding_page.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textbutton.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    final controller = Get.put(OnboardingController());
     SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: dark ? Brightness.dark : Brightness.light,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarDividerColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarIconBrightness:
            dark ? Brightness.light : Brightness.dark));
    return Scaffold(
        body: Stack(
      children: [
        PageView(
          controller: controller.pageController,
          onPageChanged: controller.updatePageController,
          children:  [
             OnboardingPage(
                title: 'Welcome to ProductivDesk',
                subTitle:
                    'Your ultimate task management companion. Stay organized, focused, and productive.',
                image: dark ? page1Dark : page1Light),
             OnboardingPage(
              title: 'Organize Your Tasks',
              subTitle:
                  'Create, prioritize, and manage your tasks with ease. Achieve your goals and stay on track.',
              image: dark ? page2Dark : page2Light,
            ),
            OnboardingPage(
              title: 'Get Started with ProductivDesk',
              subTitle:
                  "Let's get started! Create your first task, set reminders, and experience the power of productivity.",
              image: dark ? page3Dark : page3Light,
            )
          ],
        ),
        Positioned(
          top: 50.h,
          right: 20.w,
          child: AppTextButton(
            title: 'Skip',
            onPressed: () {
              controller.skipPage();
            },
          ),
        ),
        Positioned(
            top: 70.h,
            left: 20.w,
            child: SmoothPageIndicator(
              controller: controller.pageController,
              count: 3,
              onDotClicked: controller.dotNavigation,
              effect: ExpandingDotsEffect(
                activeDotColor:
                    dark ? AppColors.backgroundLight : AppColors.backgroundDark,
                dotColor: dark
                    ? AppColors.backgroundLight.withOpacity(0.5)
                    : AppColors.backgroundDark.withOpacity(0.5),
                dotWidth: 10.w,
                dotHeight: 10.w,
                spacing: 5.0,
              ),
            )),
        Positioned(
            bottom: 50.h,
            right: 20.w,
            child: CustomIconButton(
              icon: Icon(LucideIcons.arrowRight,
                  color: dark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight),
              onPressed: () {
                controller.nextPage();
              },
            ))
      ],
    ));
  }
}
