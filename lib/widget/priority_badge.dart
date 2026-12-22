import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class PriorityBadge extends StatelessWidget {
  final String priority;
  const PriorityBadge({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container(
      width: 100.w,
      height: 30.h,
      decoration: BoxDecoration(
        color: _getbackgroundColor(context, priority),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 1.h),
        child: Row(
          children: [
            Icon(
              LucideIcons.flag,
              color: _gettextColor(context, priority),
            ),
            SizedBox(width: 5.w),
            Text(
              toSentenceCase(priority),
              style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                    color:
                       _gettextColor(context, priority)
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getbackgroundColor(BuildContext context, String value) {
    final dark = HelperFunctions.isDarkMode(context);
    switch (value) {
      case 'Critical':
        return dark
            ? AppColors.criticalDark.withValues(alpha: 0.1)
            : AppColors.criticalLight.withValues(alpha: 0.1);
      case 'High':
        return dark
            ? AppColors.highDark.withValues(alpha: 0.1)
            : AppColors.highLight.withValues(alpha: 0.1);
      case 'Medium':
        return dark
            ? AppColors.mediumDark.withValues(alpha: 0.1)
            : AppColors.mediumLight.withValues(alpha: 0.1);
      case 'Low':
        return dark
            ? AppColors.lowDark.withValues(alpha: 0.1)
            : AppColors.lowLight.withValues(alpha: 0.1);
      default:
        return dark
            ? AppColors.mediumDark.withValues(alpha: 0.1)
            : AppColors.mediumLight.withValues(alpha: 0.1);
    }
  }

  Color _gettextColor(BuildContext context, String value) {
    final dark = HelperFunctions.isDarkMode(context);
    switch (value) {
      case 'Critical':
        return dark ? AppColors.criticalDark : AppColors.criticalLight;
      case 'High':
        return dark ? AppColors.highDark : AppColors.highLight;
      case 'Medium':
        return dark ? AppColors.mediumDark : AppColors.mediumLight;
      case 'Low':
        return dark ? AppColors.lowDark : AppColors.lowLight;
      default:
        return dark ? AppColors.mediumDark : AppColors.mediumLight;
    }
  }
}
