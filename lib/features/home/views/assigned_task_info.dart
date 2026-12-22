import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/tasks/data/models/task_model.dart';
import 'package:productiv_mobile/features/tasks/providers/task_notifier.dart';
import 'package:productiv_mobile/features/tasks/providers/todo_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/contributor_tile.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/time_left_container.dart';
import 'package:productiv_mobile/widget/todo_tile.dart';

class AssignedTaskInfo extends ConsumerStatefulWidget {
  final String taskTitle;
  final String taskId;
  final String taskDescription;
  final DateTime? startDate;
  final DateTime? endDate;
  final Color? taskColor;
  final String groupId;
  final List<TodoModel>? todoList;

  const AssignedTaskInfo({
    super.key,
    required this.taskTitle,
    required this.taskColor,
    required this.taskId,
    required this.taskDescription,
    required this.groupId,
    required this.startDate,
    required this.endDate,
    required this.todoList,
  });

  @override
  ConsumerState<AssignedTaskInfo> createState() => _AssignedTaskInfoState();
}

class _AssignedTaskInfoState extends ConsumerState<AssignedTaskInfo> {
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

  // final todoNotifier = ref.watch(todoNotifierProvider);
  final Set<String> completedTodos = {};

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    final totalTodos = widget.todoList?.length ?? 0;
    final progress = totalTodos == 0 ? 0.0 : completedTodos.length / totalTodos;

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
                                  color: widget.taskColor,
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
                      TimeLeftContainer(
                          color: widget.taskColor, period: 'month', value: 8),
                      Container(
                        width: 10.w,
                        height: 3.h,
                        decoration: BoxDecoration(color: widget.taskColor),
                      ),
                      TimeLeftContainer(
                        value: 12,
                        period: 'days',
                        color: widget.taskColor,
                      ),
                      Container(
                        width: 10.w,
                        height: 3.h,
                        decoration: BoxDecoration(color: widget.taskColor),
                      ),
                      TimeLeftContainer(
                        value: 18,
                        period: 'hours',
                        color: widget.taskColor,
                      ),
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
                  AutoSizeText(
                      textAlign: TextAlign.start,
                      widget.taskDescription,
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
                            height: 15.h,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r)),
                            child: LinearProgressIndicator(
                              borderRadius: BorderRadius.circular(20.r),
                              value: progress,
                              backgroundColor:
                                  widget.taskColor!.withValues(alpha: 0.5),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  widget.taskColor!),
                            ),
                          ),
                          Positioned(
                              right: 160.w,
                              child: Text(
                                  '${(progress * 100).toStringAsFixed(0)}%',
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleSmall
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
                            TodoTile(
                              enabled: true,
                              onTap: () {
                                setState(() {
                                  if (!completedTodos.contains(todo.id)) {
                                    ref
                                        .read(todoNotifierProvider.notifier)
                                        .addToCompleted(todo.id!);
                                    completedTodos.add(todo.id!);
                                  } else {
                                    ref
                                        .read(todoNotifierProvider.notifier)
                                        .removeFromCompleted(todo.id!);
                                    completedTodos.remove(todo.id!);
                                  }
                                });
                              },
                              isSelected: completedTodos.contains(todo.id),
                              todoColor: widget.taskColor!,
                              todoTitle: todo.todoName!,
                              todoId: todo.id!,
                            ),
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
                      ContributorTile(
                        color: widget.taskColor!,
                      ),
                      SizedBox(height: 20.h),
                      ActionButton(
                          onTap: () {
                            if (progress != 1) Get.back();
                            try {
                              ref
                                  .read(taskNotifierProvider.notifier)
                                  .updateTaskField(
                                      widget.taskId, widget.groupId, {
                                "completed": true,
                                "completedAt": FieldValue.serverTimestamp(),
                                "updatedAt": FieldValue.serverTimestamp(),
                              });
                            } catch (e) {
                              AppSnackbar.show(context, "error : $e");
                            }
                          },
                          title: progress != 1 ? "Continue" : "Done",
                          color: progress != 1
                              ? widget.taskColor
                              : (dark
                                  ? AppColors.successDark
                                  : AppColors.successLight))
                    ],
                  )
                ],
              ),
            ),
          )
        ]));
  }
}
