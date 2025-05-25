import 'package:flutter/material.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

class AppbarTheme {
  static const AppBarTheme lightAppBarTheme = AppBarTheme(
    backgroundColor: AppColors.primary,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontFamily: 'Poppins-Medium',
          color: AppColors.white,
          height: 1.5,
          fontSize: 16,
          fontWeight: FontWeight.w500,
    ),
    iconTheme: IconThemeData(
      color: AppColors.white,
      size: 24,
    )
    
  );


  static const AppBarTheme darkAppBarTheme = AppBarTheme(
    backgroundColor: AppColors.primaryDark,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontFamily: 'Poppins-Medium',
          color: AppColors.white,
          height: 1.5,
          fontSize: 16,
          fontWeight: FontWeight.w500,
    ),
    iconTheme: IconThemeData(
      color: AppColors.white,
      size: 24,
    )
  );
}