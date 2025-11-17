import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/provider/task_notifiier.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/assigned_by_me_card.dart';

class AllTasks extends ConsumerWidget {
  const AllTasks({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = HelperFunctions.isDarkMode(context);
    final taskNotifier = ref.watch(taskNotifierProvider);
    return ListView(
      children: [
        SizedBox(
          height: 20.h,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: InkWell(
            borderRadius: BorderRadius.circular(20.r),
            onTap: () {
              if (taskNotifier.isEmpty) {
                AppSnackbar.show(context, "No task created yet");
              } else {
                ref.read(taskNotifierProvider.notifier).deleteAllTask();
                AppSnackbar.show(context, "Tasks deleted");
              }
            },
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: Colors.transparent),
              child: Center(
                child: Icon(
                  Iconsax.trash,
                  color: dark
                      ? AppColors.warmRed
                      : AppColors.warmRed.withOpacity(0.5),
                  size: 28.sp,
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 30.h,
        ),
        Column(
          children: taskNotifier
              .map(
                (task) => Column(
                  children: [
                    AssignedByMeCard(
                      taskTitle: task.title,
                      taskId: task.id,
                      taskDescription: task.description,
                      todoCount: task.todoCount,
                      taskDateRange: task.getDateRangeString(),
                      taskColor: task.color,
                      todoList: task.todoList,
                      startDate: task.startDate,
                      endDate: task.endDate,
                    ),
                    SizedBox(
                      height: 20.h,
                    )
                  ],
                ),
              )
              .toList(),
        ),
        SizedBox(height: 20.h),
        InkWell(
          borderRadius: BorderRadius.circular(20.r),
          onTap: () {
            Get.toNamed(AppRouter.addTask);
          },
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.transparent),
            child: Center(
              child: Icon(
                Iconsax.add,
                size: 28.sp,
              ),
            ),
          ),
        )
      ],
    );
  }
}
