import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class AssignedTasks extends StatelessWidget {
  final String bgImage;
  final int daysLeft;
  final String taskName;
  final VoidCallback onPressed;
  const AssignedTasks(
      {super.key,
      required this.bgImage,
      required this.daysLeft,
      required this.taskName,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Material(
      borderRadius: BorderRadius.circular(20.r),
      child: Ink(
        width: 140.w,
        height: 188.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            image:
                DecorationImage(image: AssetImage(bgImage), fit: BoxFit.cover)
            // color: dark ? AppColors.primaryDark : AppColors.primary,
            ),
        child: InkWell(
          splashColor: dark
              ? AppColors.greyDark.withOpacity(0.5)
              : AppColors.greyLight.withOpacity(0.5),
          onTap: onPressed,
          child: Stack(children: [
            Positioned(
                top: 10.h,
                right: 10.w,
                child: Container(
                  width: 70.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: AppColors.white),
                  child: Center(
                    child: Text(
                      '$daysLeft left',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleSmall
                          ?.copyWith(color: AppColors.primaryDark),
                    ),
                  ),
                )),
            Positioned(
                top: 50.h,
                left: 8.w,
                child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: 120.w,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            taskName,
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    color: AppColors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30.h),
                        ],
                      ),
                    ))),
            Positioned(
              bottom: 10.h,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Progress',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .labelLarge
                            ?.copyWith(color: AppColors.white)),
                    SizedBox(
                      height: 5.h,
                    ),
                    SizedBox(
                        width: 120.w,
                        height: 5.h,
                        child: LinearProgressIndicator(
                          borderRadius: BorderRadius.circular(20.r),
                          value: 0.5,
                          backgroundColor:
                              AppColors.backgroundLight.withOpacity(0.2),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.white),
                        )),
                        SizedBox(height: 5.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 50.w),
                      child: Text(
                        '50%',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .labelMedium
                            ?.copyWith(color: AppColors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ]),
        ),
      ),
    );
  }
}
