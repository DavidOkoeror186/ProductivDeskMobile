import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/theme/custom%20theme/appbar_theme.dart';

class AppTheme {

  static ThemeData lightTheme = ThemeData(
    useMaterial3 : true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    appBarTheme: AppbarTheme.lightAppBarTheme,
    disabledColor: AppColors.black.withOpacity(0.38),
    
      primaryTextTheme: TextTheme(
        displayLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          height: 1.12,
          fontSize: 57.sp,
          fontWeight: FontWeight.w400,
        ),
        displayMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          height: 1.2,
          fontSize: 45.sp,
          fontWeight: FontWeight.w400,
        ),
        displaySmall: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          height: 1.22,
          fontSize: 36.sp,
          fontWeight: FontWeight.w400,
        ),
        headlineLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          fontWeight: FontWeight.w400,
          height: 1.25,
          fontSize: 32.sp,
        ),
        headlineMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          fontWeight: FontWeight.w400,
          height: 1.29,
          fontSize: 28.sp,
        ),
        headlineSmall: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          fontWeight: FontWeight.w400,
          height: 1.33,
          fontSize: 24.sp,
        ),
        titleLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          height: 1.27,
          fontSize: 22.sp,
          fontWeight: FontWeight.w400,
        ),
        titleMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.black,
          height: 1.5,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.black,
          height: 1.42,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        labelLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.black,
          height: 1.42,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        labelMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.black,
          height: 1.33,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
        labelSmall: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.black,
          height: 1.45,
          fontSize: 11.sp,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          height: 1.5,
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          height: 1.42,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.black,
          height: 1.33,
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3 : true,
    appBarTheme: AppbarTheme.darkAppBarTheme,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    disabledColor: AppColors.white.withOpacity(0.38),

    
      primaryTextTheme: TextTheme(
        displayLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          height: 1.12,
          fontSize: 57.sp,
          fontWeight: FontWeight.w400,
        ),
        displayMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          height: 1.2,
          fontSize: 45.sp,
          fontWeight: FontWeight.w400,
        ),
        displaySmall: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          height: 1.22,
          fontSize: 36.sp,
          fontWeight: FontWeight.w400,
        ),
        headlineLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          fontWeight: FontWeight.w400,
          height: 1.25,
          fontSize: 32.sp,
        ),
        headlineMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          fontWeight: FontWeight.w400,
          height: 1.29,
          fontSize: 28.sp,
        ),
        headlineSmall: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          fontWeight: FontWeight.w400,
          height: 1.33,
          fontSize: 24.sp,
        ),
        titleLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          height: 1.27,
          fontSize: 22.sp,
          fontWeight: FontWeight.w400,
        ),
        titleMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.textPrimaryDark,
          height: 1.5,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.textPrimaryDark,
          height: 1.42,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        labelLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.textPrimaryDark,
          height: 1.42,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        labelMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.textPrimaryDark,
          height: 1.33,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
        labelSmall: const TextStyle().copyWith(
          fontFamily: 'Poppins-Medium',
          color: AppColors.textPrimaryDark,
          height: 1.45,
          fontSize: 11.sp,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          height: 1.5,
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          height: 1.42,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: const TextStyle().copyWith(
          fontFamily: 'Poppins',
          color: AppColors.textPrimaryDark,
          height: 1.33,
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
  ); 

}