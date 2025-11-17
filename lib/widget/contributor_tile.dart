import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class ContributorTile extends StatefulWidget {
 
  const ContributorTile({super.key});

  @override
  State<ContributorTile> createState() => _ContributorTileState();
}

class _ContributorTileState extends State<ContributorTile> {
     bool isSelected= false;
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container(
        width: double.infinity,
        height: 70.h,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            color: dark
                ? AppColors.primaryDark.withOpacity(0.3)
                : AppColors.primary.withOpacity(0.2),
          ),
        ),
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  foregroundImage: const AssetImage(noUser),
                  radius: 30.r,
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(30.r),
                  splashFactory: InkRipple.splashFactory,
                  radius: 60.r,
                  onTap: (){
                    setState((){
                      isSelected = !isSelected;
                    });
                  },
                  child: Icon(
                   
                   isSelected ? Icons.notifications_active : Icons.notifications,
                    color: dark ? AppColors.primaryDark : AppColors.primary,
                    size: 28.sp,
                  ),
                ),
              ],
            )));
  }
}
