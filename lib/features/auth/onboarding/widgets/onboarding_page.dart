import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/onboarding_controller.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/image_widgets.dart';

class OnboardingPage extends StatelessWidget {
  final String title;
  final String image;
  final String subTitle;
  const OnboardingPage(
      {super.key,
      required this.title,
      required this.subTitle,
      required this.image});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    final controller = Get.put(OnboardingController());
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Column(
        children: [
          SizedBox(height: 10.h),
          ImageWidgets(
              asset: image,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * 0.6,
              fit: BoxFit.contain),
          SizedBox(height: 20.h),
          Text(
            title,
            style: Theme.of(context).primaryTextTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: dark
                    ? AppColors.backgroundLight
                    : AppColors.backgroundDark),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10.h),
          Text(
            subTitle,
            style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                color: dark
                    ? AppColors.backgroundLight
                    : AppColors.backgroundDark),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 70.h),
          ActionButton(
              title: 'Continue',
              onTap: () {
                controller.nextPage();
              },
            )
        ],
      ),
    );
  }
}
