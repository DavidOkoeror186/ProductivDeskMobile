import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/notification_container.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: ListView(
          children: [
            Padding(
                padding: EdgeInsets.symmetric(horizontal: 7.w),
                child: CustomTextField(
                  color: dark ? AppColors.greyDark.withOpacity(0.1): AppColors.greyLight.withOpacity(0.1),
                  iconPresent: true,
                  hint: "Search notifications",
                  height: 40.h,
                  prefixIcon: Icon(Iconsax.search_normal, color: dark ? AppColors.greyDark : AppColors.greyLight,),
                )),
            SizedBox(height: 20.h),
            Container(
              width: double.infinity,
              height: 40.h,
              decoration: BoxDecoration(
                  color: dark
                      ? AppColors.greyLight.withOpacity(0.3)
                      : AppColors.greyDark.withOpacity(0.3)),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Text(
                  'New',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Column(
                children: [
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Container(
              width: double.infinity,
              height: 40.h,
              decoration: BoxDecoration(
                  color: dark
                      ? AppColors.greyLight.withOpacity(0.3)
                      : AppColors.greyDark.withOpacity(0.3)),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Text(
                  'Today',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Column(
                children: [
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Container(
              width: double.infinity,
              height: 40.h,
              decoration: BoxDecoration(
                  color: dark
                      ? AppColors.greyLight.withOpacity(0.3)
                      : AppColors.greyDark.withOpacity(0.3)),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Text(
                  'Yesterday',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Column(
                children: [
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                  const NotificationContainer(),
                  SizedBox(height: 10.h),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
