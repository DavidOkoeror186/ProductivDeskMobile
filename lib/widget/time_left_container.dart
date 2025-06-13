import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class TimeLeftContainer extends StatelessWidget {
  final int value;
  final String period;
  const TimeLeftContainer({super.key, required this.value, required this.period});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container(
                width: 127.w,
                height: 120.w,
                decoration: BoxDecoration(
                  color: dark ? AppColors.primaryDark : AppColors.primary,
                  borderRadius: BorderRadius.circular(30.r)
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                  child: Column(
                    children: [
                      Text('$value', style: Theme.of(context).primaryTextTheme.displayLarge?.copyWith(
                        color: dark ? AppColors.backgroundDark: AppColors.backgroundLight,
                        fontWeight: FontWeight.bold
                      ),),
                     
                      Text(period, style: Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
                        color: dark ? AppColors.backgroundDark: AppColors.backgroundLight,
                        fontWeight: FontWeight.bold
                      ),),
                      
                    ],
                  ),
                ),
              );
  }
}