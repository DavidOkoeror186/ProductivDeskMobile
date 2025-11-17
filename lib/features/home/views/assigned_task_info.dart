import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/model/task_model.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/contributor_tile.dart';
import 'package:productiv_mobile/widget/time_left_container.dart';
import 'package:productiv_mobile/widget/todo_tile.dart';

class AssignedTaskInfo extends StatefulWidget {
  final String taskTitle;
  final String taskDescription;
  final DateTime? startDate;
  final DateTime? endDate;
  final List<TodoModel>? todoList;

  const AssignedTaskInfo({
    super.key,
    required this.taskTitle,
    required this.taskDescription,
    required this.startDate,
    required this.endDate,
    required this.todoList,
  });

  @override
  State<AssignedTaskInfo> createState() => _AssignedTaskInfoState();
}

class _AssignedTaskInfoState extends State<AssignedTaskInfo> {
  String _formatDate(DateTime date) {
    const months = [
      "",
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "June",
      "July",
      "Aug",
      "Sept",
      "Oct",
      "Nov",
      "Dec"
    ];
    return "${date.day} ${months[date.month]} ${date.year}";
  }

  // int getMonthDayHourDifference(DateTime start, DateTime end){
  //   final totalDays = end.difference(start).inDays;qz
  // }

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
                        AutoSizeText(
                          minFontSize: 10,
                          maxFontSize: 28,
                            widget.taskTitle,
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
                          onTap: () {
                            Get.back();
                          },
                          child: Icon(
                            Icons.keyboard_arrow_down,
                            color: dark
                                ? AppColors.backgroundLight
                                : AppColors.backgroundDark,
                          ),
                        )
                      ],
                    ),
                  ])),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 15.w, bottom: 15.h, right: 15.w),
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
                          Text(_formatDate(widget.startDate!),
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
                          Text(_formatDate(widget.endDate!),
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
                     const TimeLeftContainer(
                          period: 'month',
                          value: 8),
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
                  Expanded(
                    child: AutoSizeText(
                        textAlign: TextAlign.start,
                        widget.taskDescription,
                        style: Theme.of(context)
                            .primaryTextTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w400)),
                  ),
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
                              top: 0.h,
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
                      Text('To do List',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontSize: 20.sp)),
                      SizedBox(height: 10.h),
                      ...widget.todoList!.map((todo) {
                        return Column(
                          children: [
                            TodoTile(todoTitle: todo.todoName!, todoId: todo.id!,),
                            SizedBox(height: 20.h)
                          ],
                        );
                      }),
                      Text('Contributors',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontSize: 20.sp)),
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
