import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class NotificationContainer extends StatelessWidget {
  const NotificationContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Dismissible(
      background: Container(
          decoration: BoxDecoration(
            color: dark ? AppColors.warmRed : AppColors.lightRed,
            borderRadius: BorderRadius.circular(10.r),
          ),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.all(10),
          child: Icon(
            Icons.delete,
            color: dark ? AppColors.backgroundLight : AppColors.backgroundDark,
          )),
      secondaryBackground: Container(
          decoration: BoxDecoration(
            color: dark ? AppColors.primaryDark : AppColors.primary,
            borderRadius: BorderRadius.circular(10.r),
          ),
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.all(10),
          child: Icon(
            Icons.done_all,
            color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
          )),
      key: Key(1.toString()),
      child: Container(
          width: double.infinity,
          height: 100.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            // border: Border.all(
            //     color: dark
            //         ? AppColors.backgroundLight
            //         : AppColors.backgroundDark),
            color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
            // boxShadow: [
            //   BoxShadow(
            //       color: AppColors.black.withOpacity(0.5),
            //       blurRadius: 3,
            //       offset: const Offset(0, 5))
            //]
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 2.w,
                height: 40.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20.r),
                      topLeft: Radius.circular(20.r),
                    ),
                    color: dark ? AppColors.primaryDark : AppColors.primary),
              ),
              SizedBox(width: 20.w),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 50.h,
                    width: 50.w,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: dark
                            ? AppColors.primaryDark.withValues(alpha: 0.3)
                            : AppColors.primary.withValues(alpha: 0.3)),
                    child: Center(
                        child: Text('EP',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleLarge
                                ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary))),
                  ),
                  SizedBox(width: 20.w),
                  Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Group update: Product Team',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        SizedBox(height: 10.h),
                        AutoSizeText(
                          maxLines: 2,
                          textAlign: TextAlign.start,
                          
                          'Team changed the goal to "Launch v2.0"',
                          
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(
                                  color: dark
                                      ? AppColors.greyLight
                                      : AppColors.greyDark),
                        )
                      ])
                ],
              )
            ],
          )),
    );
  }
}
