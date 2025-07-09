import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class ActionButton extends StatelessWidget {
  final String? title;
  final VoidCallback? onTap;
  final bool isLoading;
  const ActionButton(
      {super.key, this.title, this.onTap, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Material(
      color: dark ? AppColors.primaryDark : AppColors.primary,
      borderRadius: BorderRadius.circular(10.r),
      child: Ink(
          width: double.infinity,
          height: 60.h,
          decoration: BoxDecoration(
            // color: dark ? AppColors.primaryDark : AppColors.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: InkWell(
              splashFactory: InkRipple.splashFactory,
              splashColor: dark
                  ? AppColors.greyDark.withOpacity(0.5)
                  : AppColors.greyLight.withOpacity(0.5),
              onTap: onTap,
              child: Center(
                  child: isLoading
                      ? CircularProgressIndicator(
                          color: dark
                              ? AppColors.secondaryDark
                              : AppColors.secondary)
                      : Text(title!,
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleLarge
                              ?.copyWith(
                                  color:
                                      dark ? AppColors.black : AppColors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400))))),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Icon? icon;
  final double? height;
  final double? width;
  const CustomIconButton(
      {super.key, this.onPressed, this.icon, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: Container(
          width: width ?? 60.w,
          height: height ?? 60.h,
          decoration: BoxDecoration(
            color: dark ? AppColors.primaryDark : AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: icon,
        ));
  }
}
