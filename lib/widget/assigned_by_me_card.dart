import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/home/views/assigned_task_info.dart';
import 'package:productiv_mobile/features/home/views/edit_task..dart';
import 'package:productiv_mobile/model/task_model.dart';
import 'package:productiv_mobile/provider/task_notifiier.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class AssignedByMeCard extends ConsumerStatefulWidget {
  final String? taskTitle;
  final String? taskId;
  final String? taskDescription;
  final int todoCount;
  final String? taskDateRange;
  final Color? taskColor;
  final List<TodoModel>? todoList;
  final DateTime? startDate;
  final DateTime? endDate;
  const AssignedByMeCard(
      {super.key,
      this.taskTitle,
      this.taskId,
      this.taskDescription = '',
      this.todoCount = 0,
      this.taskDateRange,
      this.taskColor,
      this.startDate,
      this.endDate,
      this.todoList});

  @override
  ConsumerState<AssignedByMeCard> createState() => _AssignedByMeCardState();
}

class _AssignedByMeCardState extends ConsumerState<AssignedByMeCard> {
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    return Container(
        width: double.infinity,
        height: 250.h,
        decoration: BoxDecoration(
            border: Border.all(
                color: dark
                    ? AppColors.backgroundLight.withOpacity(0.2)
                    : AppColors.backgroundDark.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(20.r)),
        child: Stack(
          children: [
            Positioned(
                bottom: 3.h,
                right: 20.w,
                child: Text(
                  widget.taskDateRange!,
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(
                          color: widget.taskColor, fontWeight: FontWeight.w300),
                )),
            Positioned(
                bottom: 3.h,
                left: 20.w,
                child: Text(
                  widget.todoCount > 1
                      ? "${widget.todoCount} todos"
                      : "${widget.todoCount}",
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(
                          color: widget.taskColor, fontWeight: FontWeight.w300),
                )),
            Row(children: [
              Container(
                width: 4.w,
                height: 100.h,
                margin: EdgeInsets.only(left: 0.w, top: 10.h),
                decoration: BoxDecoration(color: widget.taskColor),
              ),
              Expanded(
                child: Padding(
                    padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 5.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AutoSizeText(widget.taskTitle!,
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .titleLarge
                                    ?.copyWith(
                                        color: widget.taskColor)),
                            PopupMenuButton<String>(
                                color: dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                offset: const Offset(0, 50),
                                icon: Icon(
                                  Iconsax.more,
                                  color: dark
                                      ? AppColors.backgroundLight
                                          .withOpacity(0.5)
                                      : AppColors.backgroundDark
                                          .withOpacity(0.5),
                                ),
                                itemBuilder: (context) {
                                  return <PopupMenuEntry<String>>[
                                    PopupMenuItem<String>(
                                      value: 'Edit',
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _getIcon(context, 'Edit'),
                                          Text(
                                            'Edit',
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    color: dark
                                                        ? AppColors
                                                            .backgroundLight
                                                        : AppColors
                                                            .backgroundDark),
                                          ),
                                        ],
                                      ),
                                    ),
                                    PopupMenuItem<String>(
                                      value: 'View',
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _getIcon(context, 'View'),
                                          Text(
                                            'View',
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    color: dark
                                                        ? AppColors
                                                            .backgroundLight
                                                        : AppColors
                                                            .backgroundDark),
                                          ),
                                        ],
                                      ),
                                    ),
                                    PopupMenuItem<String>(
                                      value: 'Delete',
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _getIcon(context, 'Delete'),
                                          Text(
                                            'Delete',
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    color: dark
                                                        ? AppColors.warmRed
                                                        : AppColors.warmRed
                                                            .withOpacity(0.7)),
                                          ),
                                        ],
                                      ),
                                    )
                                  ];
                                },
                                onSelected: (value) {
                                  switch (value) {
                                    case 'Edit':
                                      Get.to(() => EditTask(
                                            taskId: widget.taskId!,
                                            tasktitle: widget.taskTitle!,
                                            taskDescription:
                                                widget.taskDescription!,
                                            todoList: widget.todoList!,
                                            taskColor: widget.taskColor!,
                                            startDate: widget.startDate,
                                            endDate: widget.endDate,
                                          ));
                                    case 'View':
                                      Get.to(() => AssignedTaskInfo(
                                          taskTitle: widget.taskTitle!,
                                          taskDescription:
                                              widget.taskDescription!,
                                          startDate: widget.startDate!,
                                          endDate: widget.endDate!,
                                          todoList: widget.todoList));

                                    case 'Delete':
                                  }
                                })
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Expanded(
                          child: AutoSizeText(widget.taskDescription!,
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w300),
                              textAlign: TextAlign.start),
                        ),
                      ],
                    )),
              )
            ]),
          ],
        ));
  }
}

Widget _getIcon(BuildContext context, String value) {
  final dark = HelperFunctions.isDarkMode(context);
  final taskColor = const AssignedByMeCard().taskColor;
  switch (value) {
    case 'Edit':
      return Icon(
        LucideIcons.pencil,
        color: taskColor,
      );
    case 'View':
      return Icon(LucideIcons.eye, color: taskColor);
    case 'Delete':
      return Icon(LucideIcons.trash,
          color: dark ? AppColors.warmRed : AppColors.warmRed.withOpacity(0.7));
    default:
      return Container();
  }
}
