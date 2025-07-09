import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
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
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
      child: Column(
        children: [
          SizedBox(height: 50.h),
          ImageWidgets(
              asset: image,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * 0.6,
              fit: BoxFit.contain),
          SizedBox(height: 40.h),
          Text(
            title,
            style: Theme.of(context).primaryTextTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: dark
                    ? AppColors.backgroundLight
                    : AppColors.backgroundDark),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
          Text(
            subTitle,
            style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                color: dark
                    ? AppColors.backgroundLight
                    : AppColors.backgroundDark),
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
