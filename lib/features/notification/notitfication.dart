import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/notification_container.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class NotitficationPage extends StatelessWidget {
  const NotitficationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Row(
                children: [
                  CustomTextField(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10.r),
                        bottomLeft: Radius.circular(10.r),
                      ),
                      width: 300.w,
                      height: 40.h,
                      controller: TextEditingController(),
                      hint: 'Search',
                      borderColor:
                          dark ? AppColors.primaryDark : AppColors.primary),
                  SizedBox(width: 5.w),
                  Expanded(
                      child: Material(
                    color: dark ? AppColors.primaryDark : AppColors.primary,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10.r),
                      bottomRight: Radius.circular(10.r),
                    ),
                    child: Ink(
                      height: 40.h,
                      decoration:  BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10.r),
                          bottomRight: Radius.circular(10.r),
                        )
                      ),
                      child: InkWell(
                        splashFactory: InkSparkle.splashFactory,
                        splashColor: dark
                            ? AppColors.greyDark.withOpacity(0.5)
                            : AppColors.greyLight.withOpacity(0.5),
                        onTap: () {},
                        child: Icon(
                          LucideIcons.search,
                          size: 20.sp,
                          color: dark
                              ? AppColors.backgroundDark
                              : AppColors.backgroundLight,
                        ),
                      ),
                    ),
                  ))
                ],
              ),
            ),
            SizedBox(height: 20.h),
            Container(
              width: double.infinity,
              height: 40.h,
              decoration: BoxDecoration(
                color:
                    dark ? AppColors.greyLight.withOpacity(0.3) : AppColors.greyDark.withOpacity(0.3)              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Text('New',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),),
              ),
            ),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal:10.w, vertical : 10.h),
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
                color:
                    dark ? AppColors.greyLight.withOpacity(0.3) : AppColors.greyDark.withOpacity(0.3)              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Text('Today',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),),
              ),
            ),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal:10.w, vertical : 10.h),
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
                color:
                    dark ? AppColors.greyLight.withOpacity(0.3) : AppColors.greyDark.withOpacity(0.3)              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Text('Yesterday',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),),
              ),
            ),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal:10.w, vertical : 10.h),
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
