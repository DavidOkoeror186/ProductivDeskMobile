import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/provider/task_notifiier.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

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
                    Container(
                        width: double.infinity,
                        height: 250.h,
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: dark
                                  ? AppColors.backgroundLight.withOpacity(0.5)
                                  : AppColors.backgroundDark.withOpacity(0.5),
                            ),
                            borderRadius: BorderRadius.circular(20.r)),
                        child: Stack(
                          children: [
                            Positioned(
                                bottom: 3.h,
                                right: 20.w,
                                child: Text(
                                  task.getDateRangeString(),
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium
                                      ?.copyWith(
                                          color: task.color,
                                          fontWeight: FontWeight.w300),
                                )),
                            Positioned(
                                bottom: 3.h,
                                left: 20.w,
                                child: Text(
                                task.todoCount > 1 ?  "${task.todoCount} todos" :  "${task.todoCount} todo",
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium
                                      ?.copyWith(
                                          color: task.color,
                                          fontWeight: FontWeight.w300),
                                )),
                            Row(children: [
                              Container(
                                width: 4.w,
                                height: 100.h,
                                margin: EdgeInsets.only(left: 0.w, top: 10.h),
                                decoration: BoxDecoration(color: task.color),
                              ),
                              Expanded(
                                child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 20.w, right: 20.w, top: 5.h),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            AutoSizeText(task.title,
                                                style: Theme.of(context)
                                                    .primaryTextTheme
                                                    .titleLarge
                                                    ?.copyWith(
                                                        color: task.color)),
                                            PopupMenuButton<String>(
                                                color: dark
                                                    ? AppColors.backgroundDark
                                                    : AppColors.backgroundLight,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.r),
                                                ),
                                                offset: const Offset(0, 50),
                                                icon: Icon(
                                                  Iconsax.more,
                                                  color: dark
                                                      ? AppColors
                                                          .backgroundLight
                                                      : AppColors
                                                          .backgroundDark,
                                                ),
                                                itemBuilder: (context) {
                                                  return <PopupMenuEntry<
                                                      String>>[
                                                    PopupMenuItem<String>(
                                                      value: 'Edit',
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          _getIcon(
                                                              context, 'Edit'),
                                                          Text(
                                                            'Edit',
                                                            style: Theme.of(
                                                                    context)
                                                                .primaryTextTheme
                                                                .titleMedium
                                                                ?.copyWith(
                                                                    color: dark
                                                                        ? AppColors
                                                                            .primaryDark
                                                                        : AppColors
                                                                            .primary),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    PopupMenuItem<String>(
                                                      value: 'View',
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          _getIcon(
                                                              context, 'View'),
                                                          Text(
                                                            'View',
                                                            style: Theme.of(
                                                                    context)
                                                                .primaryTextTheme
                                                                .titleMedium
                                                                ?.copyWith(
                                                                    color: dark
                                                                        ? AppColors
                                                                            .primaryDark
                                                                        : AppColors
                                                                            .primary),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    PopupMenuItem<String>(
                                                      value: 'Delete',
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          _getIcon(context,
                                                              'Delete'),
                                                          Text(
                                                            'Delete',
                                                            style: Theme.of(
                                                                    context)
                                                                .primaryTextTheme
                                                                .titleMedium
                                                                ?.copyWith(
                                                                    color: dark
                                                                        ? AppColors
                                                                            .warmRed
                                                                        : AppColors
                                                                            .warmRed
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
                                                      Get.toNamed(
                                                          AppRouter.editTask);

                                                    case 'View':
                                                      Get.toNamed(AppRouter
                                                          .assignedTaskInfo);

                                                    case 'Delete':
                                                      ref
                                                          .read(
                                                              taskNotifierProvider
                                                                  .notifier)
                                                          .removeTask(task);
                                                  }
                                                })
                                          ],
                                        ),
                                        SizedBox(height: 10.h),
                                        Expanded(
                                          child: AutoSizeText(task.description,
                                              style: Theme.of(context)
                                                  .primaryTextTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w300),
                                              textAlign: TextAlign.start),
                                        ),
                                      ],
                                    )),
                              )
                            ]),
                          ],
                        )),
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

Widget _getIcon(BuildContext context, String value) {
  final dark = HelperFunctions.isDarkMode(context);
  switch (value) {
    case 'Edit':
      return Icon(
        LucideIcons.pencil,
        color: dark ? AppColors.primaryDark : AppColors.primary,
      );
    case 'View':
      return Icon(LucideIcons.eye,
          color: dark ? AppColors.primaryDark : AppColors.primary);
    case 'Delete':
      return Icon(LucideIcons.trash,
          color: dark ? AppColors.warmRed : AppColors.warmRed.withOpacity(0.7));
    default:
      return Container();
  }
}
