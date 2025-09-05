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
      onTap: () {},
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
        width: double.infinity,
        height: 55.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
                color: dark ? AppColors.greyDark : AppColors.greyLight)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ImageWidgets(
              asset: asset,
              width: 30.w,
              height: 30.h,
            ),

             SizedBox(width: 70.w),
            Text("Continue with $title", style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
              color: dark ? AppColors.white : AppColors.black
            ), )
          ],
        ),
      ),
    );
  }
}
