import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class ActionButton extends StatelessWidget {
  final String? title;
  final Color? color;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool iconPresent;
  final bool isLoading;
  final BorderRadius? borderRadius;
  const ActionButton(
      {super.key,
      this.title,
      this.onTap,
      this.icon,
      this.iconPresent = false,
      this.isLoading = false,
      this.borderRadius,
      this.color});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Material(
      elevation: 4,
      color: color ?? (dark ? AppColors.primaryDark : AppColors.primary),
      borderRadius: borderRadius ?? BorderRadius.circular(20.r),
      child: Ink(
          width: double.infinity,
          height: 55.h,
          decoration: BoxDecoration(
            // color: dark ? AppColors.primaryDark : AppColors.primary,
            shape: BoxShape.rectangle,
            borderRadius: borderRadius ?? BorderRadius.circular(20.r),
          ),
          child: InkWell(
              borderRadius: borderRadius ?? BorderRadius.circular(20.r),
              splashFactory: InkSparkle.splashFactory,
              splashColor: dark
                  ? AppColors.greyDark.withValues(alpha: 0.5)
                  : AppColors.greyLight.withValues(alpha: 0.5),
              onTap: onTap,
              child: Center(
                  child: isLoading
                      ? SizedBox(
                        height: 30.h,
                        width: 30.w,
                        child: CircularProgressIndicator(
                          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical : 5.h),
                            color: dark
                                ? AppColors.backgroundDark
                                : AppColors.backgroundLight,
                          ),
                      )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (iconPresent)
                              Icon(
                                icon,
                                color: dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight,
                              ),
                            Text(title!,
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .titleLarge
                                    ?.copyWith(
                                        color: dark
                                            ? AppColors.black
                                            : AppColors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w400))
                          ],
                        )))),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Icon icon;
  final double? height;
  final double? width;
  const CustomIconButton(
      {super.key, this.onPressed, this.height, this.width, required this.icon});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(50.r),
      child: Ink(
        width: width ?? 60.w,
        height: height ?? 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50.r),
          color: dark ? AppColors.primaryDark : AppColors.primary,
        ),
        child: InkWell(
            borderRadius: BorderRadius.circular(50.r),
            splashColor: dark
                ? AppColors.greyDark.withValues(alpha: 0.4)
                : AppColors.greyLight.withValues(alpha: 0.4),
            splashFactory: InkSparkle.splashFactory,
            onTap: onPressed,
            child: icon),
      ),
    );
  }
}
