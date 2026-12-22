import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/features/home/views/add_task.dart';
import 'package:productiv_mobile/features/tasks/providers/task_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/task_card.dart';

class AllTasks extends ConsumerStatefulWidget {
  final String groupId; 
  const AllTasks({super.key, required this.groupId});

  @override
  ConsumerState<AllTasks> createState() => _AllTasksState();
}

class _AllTasksState extends ConsumerState<AllTasks> {
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    
    print("AllTasks groupId: ${widget.groupId}");
    final taskNotifier = ref.watch(taskNotifierProvider);

    final groupTasks = taskNotifier
        .where((task) =>
            task.groupId != null &&
            task.groupId!.isNotEmpty &&
            task.groupId == widget.groupId)
        .toList();

    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      children: [
        SizedBox(height: 20.h),
        Align(
          alignment: Alignment.centerRight,
          child: InkWell(
            borderRadius: BorderRadius.circular(20.r),
            onTap: () {
              if (groupTasks.isEmpty) {
                AppSnackbar.show(context, "No task created yet");
              } else {
                for (var task in groupTasks) {
                  // ref.read(taskNotifierProvider.notifier).deleteTask(task.id!);
                }
                AppSnackbar.show(context, "Tasks deleted");
              }
            },
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.transparent,
              ),
              child: Center(
                child: Icon(
                  Iconsax.trash,
                  color: dark
                      ? AppColors.warmRed
                      : AppColors.warmRed.withValues(alpha: 0.5),
                  size: 28.sp,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 30.h),
        if (groupTasks.isEmpty)
          Center(
            child: Padding(
              padding: EdgeInsets.only(top: 100.h),
              child: Column(
                children: [
                  Icon(Iconsax.task, size: 64.sp, color: Colors.grey),
                  SizedBox(height: 16.h),
                  Text(
                    'No tasks yet',
                    style: TextStyle(fontSize: 18.sp, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        if (groupTasks.isNotEmpty)
          ...groupTasks.map((task) => Column(
                children: [
                  TaskCard(
                    taskTitle: task.title,
                    groupId: task.groupId,
                    taskId: task.id,
                    taskDescription: task.description,
                    todoCount: task.todoCount,
                    taskDateRange: task.getDateRangeString(),
                    taskColor: task.color,
                    todoList: task.todoList,
                    startDate: task.startDate,
                    endDate: task.endDate,
                    priority: task.priority,
                  ),
                  SizedBox(height: 20.h),
                ],
              )),
        SizedBox(height: 20.h),
        Center(
          child: InkWell(
            borderRadius: BorderRadius.circular(20.r),
            onTap: () {
              Get.to(() => AddTask(groupId: widget.groupId));
            },
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.transparent,
              ),
              child: Center(
                child: Icon(Iconsax.add, size: 28.sp),
              ),
            ),
          ),
        ),
        SizedBox(height: 40.h),
      ],
    );
  }
}