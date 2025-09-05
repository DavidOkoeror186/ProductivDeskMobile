import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class GroupDetails extends StatefulWidget {

  const GroupDetails({super.key});

  @override
  State<GroupDetails> createState() => _GroupDetailsState();
}

class _GroupDetailsState extends State<GroupDetails> {
  bool isAdmin = true;
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return  Scaffold(
      body: SafeArea(
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Material(
                  borderRadius: BorderRadius.circular(50.r),
                  color: Colors.transparent,
                  child: Ink(
                    width: 40.w,
                    height: 40.h,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: Colors.transparent),
                    child: InkWell(
                      radius: 60.r,
                      splashColor: dark
                          ? AppColors.greyDark.withOpacity(0.2)
                          : AppColors.greyLight.withOpacity(0.2),
                      splashFactory: InkSparkle.splashFactory,
                      borderRadius: BorderRadius.circular(50.r),
                      onTap: () {
                        Get.back();
                      },
                      child: Center(
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 20.sp,
                          color: dark
                              ? AppColors.backgroundLight
                              : AppColors.backgroundDark,
                        ),
                      ),
                    ),
                  ),
                ),
                      SizedBox(
                        height: 30.h,
                        width: 200.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircleAvatar(
                              radius: 15.r,
                              backgroundImage:const AssetImage(noUser),
                            ),
                            Text('Flutter Dev Space', style: Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
                              color: dark ? AppColors.primaryDark : AppColors.primary
                            ),)
                          ],
                        ),
                      ),
                           Material(
                  borderRadius: BorderRadius.circular(50.r),
                  color: Colors.transparent,
                  child: Ink(
                    width: 40.w,
                    height: 40.h,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: Colors.transparent),
                    child: InkWell(
                      radius: 60.r,
                      splashColor: dark
                          ? AppColors.greyDark.withOpacity(0.2)
                          : AppColors.greyLight.withOpacity(0.2),
                      splashFactory: InkSparkle.splashFactory,
                      borderRadius: BorderRadius.circular(50.r),
                      onTap: () {
                        
                      },
                      child: Center(
                        child: Icon(
                          Icons.more_vert_outlined,
                          size: 20.sp,
                          color: dark
                              ? AppColors.backgroundLight
                              : AppColors.backgroundDark,
                        ),
                      ),
                    ),
                  ),
                ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                
                  // ListView(
                  //   children: [
                       
                  //   ],
                  // ),
                ],
              ),
              )),
    );
  }
}
