import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/contributor_tile.dart';
import 'package:productiv_mobile/widget/time_left_container.dart';
import 'package:productiv_mobile/widget/todo_tile.dart';

class AssignedTaskInfo extends StatelessWidget {
  
  const AssignedTaskInfo({super.key});
  

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
        backgroundColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        body: Column(children: [
          Padding(
              padding: EdgeInsets.only(left: 15.w, right: 15.h, top: 10.h),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Edit Worksheet',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .headlineLarge
                              ?.copyWith(
                                  color: dark
                                      ? AppColors.primaryDark
                                      : AppColors.primary,
                                  fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 30.w),
                        GestureDetector(
                          onTap: (){
                            navController.updateIndex(0);
                            Get.back();
                        
                          },
                          child: Container(
                            width: 40.w,
                            height: 40.h,
                            decoration: BoxDecoration(
                                color: dark
                                    ? AppColors.primaryDark
                                    : AppColors.primary,
                                borderRadius: BorderRadius.circular(15.r)),
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: dark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight,
                            ),
                          ),
                        )
                      ],
                    ),
                  ])),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 15.w, bottom: 15.h,right: 15.w),
              child: ListView(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'start',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(fontSize: 20.sp),
                          ),
                          // SizedBox(height: 5.h),
                          Text('20 Feb 2025',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w300))
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'end',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(fontSize: 20.sp),
                          ),
                          // SizedBox(height: 5.h),
                          Text('20 Mar 2025',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w300))
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      const TimeLeftContainer(period: 'month', value: 0),
                      Container(
                        width: 10.w,
                        height: 3.h,
                        decoration: BoxDecoration(
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary),
                      ),
                      const TimeLeftContainer(value: 12, period: 'days'),
                      Container(
                        width: 10.w,
                        height: 3.h,
                        decoration: BoxDecoration(
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary),
                      ),
                      const TimeLeftContainer(value: 18, period: 'hours'),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Text('Description',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                            fontSize: 20.sp,
                          )),
                  Text(
                      'User Experience (UX) is the essence of digital interaction, covering everything from screens and touchpoints to sounds and lights. Its evolution, from graphical interfaces to a multidisciplinary field, shapes modern best practices and defines a dedicated profession.',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w400)),
                  SizedBox(
                    height: 20.h,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Progress',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .titleMedium
                            ?.copyWith(
                              fontSize: 20.sp,
                            ),
                      ),
                      SizedBox(height: 3.h),
                      Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 25.h,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r)),
                            child: LinearProgressIndicator(
                              borderRadius: BorderRadius.circular(20.r),
                              value: 0.8,
                              backgroundColor: dark
                                  ? AppColors.primaryDark.withOpacity(0.2)
                                  : AppColors.primary.withOpacity(0.2),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                dark
                                    ? AppColors.primaryDark
                                    : AppColors.primary,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 5.h,
                              right: 160.w,
                              child: Text('80%',
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium
                                      ?.copyWith(
                                          color: dark
                                              ? AppColors.backgroundDark
                                              : AppColors.backgroundLight)))
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Text('To do List', style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                        fontSize: 20.sp)
                      ),
                      SizedBox(height: 10.h),
                      const TodoTile(todoTitle: 'Design the UI'),
                      SizedBox(height: 10.h),
                      const TodoTile(todoTitle: 'Develop the Backend'),
                      SizedBox(height: 10.h),
                      const TodoTile(todoTitle: 'Design the UI'),
                      SizedBox(height: 10.h),
                      const TodoTile(todoTitle: 'Develop the Backend'),
                      SizedBox(height: 10.h),
                      const TodoTile(todoTitle: 'Design the UI'),
                      SizedBox(height: 10.h),
                      const TodoTile(todoTitle: 'Develop the Backend'),
                      SizedBox(height: 10.h),
                      const TodoTile(todoTitle: 'Design the UI'),
                      SizedBox(height: 10.h),
                      const TodoTile(todoTitle: 'Develop the Backend'),
                      SizedBox(height: 20.h),
                      Text('Contributors', style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                        fontSize: 20.sp)
                      ),
                      SizedBox(height: 10.h),
                      const ContributorTile(),

                    ],
                  )
                ],
              ),
            ),
          )
        ]));
  }
}
