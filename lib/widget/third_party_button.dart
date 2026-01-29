import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/image_widgets.dart';

class ThirdPartyButton extends StatelessWidget {
  final String asset;
  final String title;
  const ThirdPartyButton({super.key, required this.asset, required this.title});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return InkWell(
        splashColor: dark
            ? AppColors.primaryDark.withOpacity(0.05)
            : AppColors.primary.withOpacity(0.05),
        onTap: () {},
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
          width: 100.w,
          height: 55.h,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                  width: 2.w,
                  color: dark
                      ? AppColors.greyDark.withOpacity(0.4)
                      : AppColors.greyLight.withOpacity(0.4))),
          child: Center(
            child: ImageWidgets(
              asset: asset,
              width: 30.w,
              height: 30.h,
            ),
          ),
        ));
  }
}
