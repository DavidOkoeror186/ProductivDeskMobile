import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class NotitficationPage extends StatelessWidget {
  const NotitficationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
        child: ListView(
          children: [
            Row(
              children: [
                CustomTextField(
                    width: 330.w,
                    hint: 'Search',
                    borderColor:
                        dark ? AppColors.primaryDark : AppColors.primary),
                SizedBox(width: 10.w),
                Expanded(
                    child: Material(
                  color: dark ? AppColors.primaryDark : AppColors.primary,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10.r),
                    bottomRight: Radius.circular(10.r),
                  ),
                  child: Ink(
                    height: 60.h,
                    decoration: const BoxDecoration(),
                    child: InkWell(
                      splashFactory: InkSparkle.splashFactory,
                      splashColor: dark
                          ? AppColors.greyDark.withOpacity(0.5)
                          : AppColors.greyLight.withOpacity(0.5),
                      onTap: () {},
                      child: Icon(
                        LucideIcons.search,
                        size: 28.sp,
                        color: dark
                            ? AppColors.backgroundDark
                            : AppColors.backgroundLight,
                      ),
                    ),
                  ),
                ))
              ],
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
