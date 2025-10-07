import 'package:flutter/material.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

class HelperFunctions {
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }
}

class AppSnackbar {
  static void show(BuildContext context, String message) {
    final dark = HelperFunctions.isDarkMode(context);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message,
          style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                color:
                    dark ? AppColors.backgroundDark : AppColors.backgroundLight,
              )),
      dismissDirection: DismissDirection.horizontal,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(milliseconds: 1000),
      backgroundColor:
          dark ? AppColors.backgroundLight : AppColors.backgroundDark,
    ));
  }
}

String getInitials(String name) {
  List<String> parts = name.trim().split(" ");
  if (parts.length == 1) return parts[0][0].toUpperCase();
  return parts[0][0].toUpperCase() + parts[1][0].toUpperCase();
}
