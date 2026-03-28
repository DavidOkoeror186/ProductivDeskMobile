import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:productiv_mobile/enums/group_role.dart';
import 'package:productiv_mobile/features/home/views/assigned_task_info.dart';
import 'package:productiv_mobile/features/home/views/edit_task..dart';
import 'package:productiv_mobile/features/tasks/data/models/task_model.dart';
import 'package:productiv_mobile/features/tasks/providers/auth_provider.dart';
import 'package:productiv_mobile/features/tasks/providers/task_notifier.dart';
import 'package:productiv_mobile/features/tasks/providers/todo_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/priority_badge.dart';

class TaskCard extends ConsumerStatefulWidget {
  final String? taskTitle;
  final String? taskId;
  final String? taskDescription;
  final int todoCount;
  final String? taskDateRange;
  final Color? taskColor;
  final List<TodoModel>? todoList;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? priority;
  final String? groupId;
  final List<dynamic>? admins;
  final List<dynamic>? members;
  final String? completed;
  const TaskCard(
      {super.key,
      this.admins,
      this.members,
      this.taskTitle,
      this.groupId,
      this.taskId,
      this.priority,
      this.taskDescription = '',
      this.todoCount = 0,
      this.taskDateRange,
      this.completed,
      this.taskColor,
      this.startDate,
      this.endDate,
      this.todoList});

  @override
  ConsumerState<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends ConsumerState<TaskCard> {
  OverlayEntry? _deleteOverlay;
  GroupRole getUserRole(String? uid) {
    if (uid == null) return GroupRole.guest;
    final admins = widget.admins ?? const <String>[];
    final members = widget.members ?? const <String>[];
    if (admins.contains(uid)) {
      return GroupRole.admin;
    }
    if (members.contains(uid)) {
      return GroupRole.member;
    }
    return GroupRole.guest;
  }

  void showDeleteOverlay(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    _deleteOverlay = OverlayEntry(builder: (context) {
      return Stack(
        children: [
          GestureDetector(
              onTap: () {
                _removeOverlay();
              },
              child: AnimatedOpacity(
                opacity: 0.5,
                duration: const Duration(seconds: 2),
                child: Container(
                  height: double.infinity,
                  width: double.infinity,
                  color: Colors.black,
                ),
              )),
          Center(
            child: Material(
              borderRadius: BorderRadius.circular(30.r),
              color:
                  dark ? AppColors.backgroundDark : AppColors.backgroundLight,
              child: SizedBox(
                width: 300.w,
                height: 150.w,
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Are you sure you want to delete ${widget.taskTitle}?',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .bodyMedium
                            ?.copyWith(
                              color: dark
                                  ? AppColors.backgroundLight
                                  : AppColors.backgroundDark,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 100.w,
                            height: 40.w,
                            child: ActionButton(
                                color: dark
                                    ? AppColors.greyLight.withOpacity(0.3)
                                    : AppColors.greyLight.withOpacity(0.3),
                                title: 'Cancel',
                                onTap: () {
                                  _removeOverlay();
                                }),
                          ),
                          SizedBox(
                            width: 100.w,
                            height: 40.w,
                            child: ActionButton(
                                color: dark
                                    ? AppColors.warmRed
                                    : AppColors.warmRed.withOpacity(0.3),
                                title: 'Delete',
                                onTap: () {
                                  try {
                                    ref
                                        .read(taskNotifierProvider.notifier)
                                        .deleteTask(
                                            TaskModel(
                                              id: widget.taskId,
                                              title: widget.taskTitle!,
                                              description:
                                                  widget.taskDescription!,
                                              color: widget.taskColor!,
                                              startDate: widget.startDate!,
                                              endDate: widget.endDate!,
                                              todoList: widget.todoList!,
                                              createdAt: DateTime.now(),
                                              updatedAt: DateTime.now(),
                                              todoCount: widget.todoCount,
                                              completedAt: DateTime.now(),
                                            ),
                                            widget.groupId!);
                                    AppSnackbar.show(
                                      context,
                                      'Task deleted Successfully',
                                      undo: true,
                                    );
                                    _removeOverlay();
                                  } catch (e) {
                                    print("Error deleting task: $e");
                                    AppSnackbar.show(
                                        context, 'Error deleting task: $e');
                                  }
                                }),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      );
    });
    Overlay.of(context, rootOverlay: true).insert(_deleteOverlay!);
  }

  void _removeOverlay() {
    _deleteOverlay?.remove();
    _deleteOverlay = null;
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    final getTodoCount =
        ref.read(todoNotifierProvider.notifier).getCompletedTodoCount();
    final uid = ref.read(authProvider.notifier).uid;
    final role = getUserRole(uid);

    return Container(
      width: double.infinity,
      height: 250.h,
      decoration: BoxDecoration(
          color: widget.taskColor?.withOpacity(0.2),
          border: Border(
            left: BorderSide(
              color: widget.taskColor!,
              width: 5.w,
            ),
          ),
          // boxShadow: [
          //   BoxShadow(
          //     blurRadius: 5,
          //     color: AppColors.backgroundDark.withOpacity(0.5),
          //     offset: const Offset(-1, 2),
          //     //spreadRadius:2
          //   )
          // ],
          borderRadius: BorderRadius.circular(30.r)),
      child: Padding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 5.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PriorityBadge(priority: widget.priority!),
                  PopupMenuButton<String>(
                      color: dark
                          ? AppColors.backgroundDark
                          : AppColors.backgroundLight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      offset: const Offset(0, 50),
                      icon: Icon(
                        MdiIcons.dotsVertical,
                        color: dark
                            ? AppColors.backgroundLight.withOpacity(0.5)
                            : AppColors.backgroundDark.withOpacity(0.5),
                      ),
                      itemBuilder: (context) {
                        return role == GroupRole.admin
                            ? <PopupMenuEntry<String>>[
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
                                                    ? AppColors.backgroundLight
                                                    : AppColors.backgroundDark),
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
                                                    ? AppColors.backgroundLight
                                                    : AppColors.backgroundDark),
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
                              ]
                            : [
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
                                                    ? AppColors.backgroundLight
                                                    : AppColors.backgroundDark),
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
                                                    ? AppColors.backgroundLight
                                                    : AppColors.backgroundDark),
                                      ),
                                    ],
                                  ),
                                ),
                              ];
                      },
                      onSelected: (value) {
                        switch (value) {
                          case 'Edit':
                            Get.to(() => EditTask(
                                    task: TaskModel(
                                  groupId: widget.groupId,
                                  id: widget.taskId,
                                  title: widget.taskTitle!,
                                  description: widget.taskDescription!,
                                  color: widget.taskColor!,
                                  startDate: widget.startDate!,
                                  endDate: widget.endDate!,
                                  todoList: widget.todoList!,
                                  createdAt: DateTime.now(),
                                  updatedAt: DateTime.now(),
                                  todoCount: widget.todoCount,
                                  completedAt: DateTime.now(),
                                )));
                            break;
                          case 'View':
                            Get.to(
                                () => AssignedTaskInfo(
                                    taskId: widget.taskId!,
                                    groupId: widget.groupId!,
                                    taskColor: widget.taskColor,
                                    taskTitle: widget.taskTitle!,
                                    taskDescription: widget.taskDescription!,
                                    startDate: widget.startDate!,
                                    endDate: widget.endDate!,
                                    todoList: widget.todoList),
                                transition: Transition.downToUp,
                                duration: const Duration(seconds: 1));
                            break;
                          case 'Delete':
                            showDeleteOverlay(context);
                            break;
                        }
                      })
                ],
              ),
              SizedBox(height: 5.h),
              AutoSizeText(
                widget.taskTitle!,
                style: Theme.of(context)
                    .primaryTextTheme
                    .titleLarge
                    ?.copyWith(color: widget.taskColor),
              ),
              SizedBox(height: 10.h),
              AutoSizeText(widget.taskDescription!,
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w400),
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Progress",
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleSmall
                        ?.copyWith(
                            color: dark
                                ? AppColors.greyDark
                                : AppColors.greyLight),
                  ),
                  Text("$getTodoCount/${widget.todoCount} tasks",
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleSmall
                          ?.copyWith(
                              color: dark
                                  ? AppColors.backgroundLight
                                  : AppColors.backgroundDark)),
                ],
              ),
              SizedBox(height: 10.h),
              Container(
                width: double.infinity,
                height: 10.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: LinearProgressIndicator(
                  minHeight: 10.h,
                  borderRadius: BorderRadius.circular(20.r),
                  value: getTodoCount / widget.todoCount,
                  backgroundColor: dark
                      ? AppColors.backgroundLight.withOpacity(0.2)
                      : AppColors.backgroundDark.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(widget.taskColor!),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              SizedBox(
                width: 150.w,
                height: 20.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Icon(
                      MdiIcons.calendarOutline,
                      color: dark ? AppColors.greyDark : AppColors.greyLight,
                    ),
                    Text(widget.taskDateRange!,
                        style: Theme.of(context)
                            .primaryTextTheme
                            .bodySmall
                            ?.copyWith(
                                color: dark
                                    ? AppColors.greyDark
                                    : AppColors.greyLight)),
                    Icon(
                      MdiIcons.accountMultipleOutline,
                      color: dark ? AppColors.greyDark : AppColors.greyLight,
                    ),
                    Text(
                      "3",
                      style: Theme.of(context)
                          .primaryTextTheme
                          .bodySmall
                          ?.copyWith(
                              color: dark
                                  ? AppColors.greyDark
                                  : AppColors.greyLight),
                    )
                  ],
                ),
              )
            ],
          )),
    );
  }
}

Widget _getIcon(BuildContext context, String value) {
  final dark = HelperFunctions.isDarkMode(context);
  final taskColor = const TaskCard().taskColor;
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
