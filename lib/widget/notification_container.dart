import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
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
        child:  Icon(Icons.delete, color: dark ? AppColors.backgroundLight : AppColors.backgroundDark,)
      ),
      secondaryBackground: Container(
        decoration: BoxDecoration(
          color: dark ? AppColors.primaryDark : AppColors.primary,
          borderRadius: BorderRadius.circular(10.r),
        
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.all(10),
         child:  Icon(Icons.done_all,  color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,)
      ),
     
      key: Key(1.toString()),
      child: Container(
          width: double.infinity,
          height: 100.h,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              // border: Border.all(color: dark ? AppColors.backgroundLight : AppColors.backgroundDark ),
              color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
              boxShadow: [
                BoxShadow(
                    color: AppColors.black.withOpacity(0.5),
                    blurRadius: 3,
                    offset: const Offset(0, 5))
              ]),
          child: Center(
            child: Padding(
              padding: EdgeInsets.only(left: 10.w, right: 5.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 30.r,
                    backgroundImage: const AssetImage(noUser),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 20.w),
                    width: 1.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                        color: dark ? AppColors.primaryDark : AppColors.primary),
                  ),
                  // SizedBox(
                  //   width: 20.w,
                  // ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // SizedBox(height: 20.h),
                        Text(
                          'Anyanwu Blessed pinged you',
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '"Please, update the repository before 6pm today,pokfjivkr"',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .labelSmall
                                  ?.copyWith(fontWeight: FontWeight.w300),
                              textAlign: TextAlign.left,
                              maxLines: null,
                              overflow: TextOverflow.visible,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )),
    );
  }
}
