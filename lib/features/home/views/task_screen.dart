import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SafeArea(
          child: ListView(
        children: [
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {},
                  child: SizedBox(
                    width: 170.w,
                    height: 60.h,
                   
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(
                        CupertinoIcons.calendar_today,
                        color: dark ? AppColors.primaryDark : AppColors.primary,
                      ),
                      
                      Text(
                        'May, 2025',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      )
                    ],
                  ),
                  )
                ),
                InkWell(
                  onTap: () {
                    Get.toNamed(AppRouter.addTask);
                    
                  },
                  child: Container(
                      width: 130.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color:
                              dark ? AppColors.primaryDark : AppColors.primary),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Icon(CupertinoIcons.add,
                                color: dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight),
                            Text(
                              'Add Task',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(
                                      fontSize: 20,
                                      color: dark
                                          ? AppColors.backgroundDark
                                          : AppColors.backgroundLight),
                            ),
                          ],
                        ),
                      )),
                )
              ],
            ),
          )
        ],
      )),
    );
  }
}
