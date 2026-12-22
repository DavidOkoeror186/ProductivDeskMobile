import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart'
    as picker;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/tasks/data/models/task_model.dart';
import 'package:productiv_mobile/features/tasks/providers/task_notifier.dart';
import 'package:productiv_mobile/features/tasks/providers/todo_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/customdropdown.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class EditTask extends ConsumerStatefulWidget {
  final TaskModel task;
  final String? groupId;
  const EditTask({
    super.key,
    required this.task,
    this.groupId,
  });

  @override
  ConsumerState<EditTask> createState() => _EditTaskState();
}

class _EditTaskState extends ConsumerState<EditTask> {
  DateTime? startDate;
  DateTime? endDate;
  DateTime? selectedDate;
  Color? selectedColor;
  String? selectedPriority;
  late TaskModel originalTask;
  late TaskModel editedTask;
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();
    originalTask = widget.task;
    editedTask = widget.task;
    titleController = TextEditingController(text: widget.task.title);
    descriptionController =
        TextEditingController(text: widget.task.description);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  bool isFieldChanged(originalTask, editedTask) {
    return originalTask.title != editedTask.title ||
        originalTask.description != editedTask.description ||
        originalTask.startDate != editedTask.startDate ||
        originalTask.endDate != editedTask.endDate ||
        originalTask.color != editedTask.color ||
        originalTask.todoCount != editedTask.todoCount ||
        !listEquals(originalTask.todoList, editedTask.todoList);
  }

  void onSave() {
    final updatedTask = TaskModel(
        id: originalTask.id,
        todoList: ref.read(todoNotifierProvider),
        title: titleController.text,
        description: descriptionController.text,
        color: selectedColor ?? originalTask.color,
        startDate: startDate ?? originalTask.startDate,
        endDate: endDate ?? originalTask.endDate,
        createdAt: originalTask.createdAt,
        updatedAt: DateTime.now(),
        todoCount: ref.read(todoNotifierProvider).length);

    if (!isFieldChanged(originalTask, updatedTask)) {
      AppSnackbar.show(context, 'No Changes made!');
      return;
    }

    final changedFields = getUpdatedField(originalTask, updatedTask);

    if (changedFields.length > 6) {
      ref.read(taskNotifierProvider.notifier).updateTask(updatedTask, widget.groupId!);
    } else {
      ref
          .read(taskNotifierProvider.notifier)
          .updateTaskField(updatedTask.id!, widget.groupId!, changedFields);
    }
  }

  Map<String, dynamic> getUpdatedField(originalTask, editedTask) {
    Map<String, dynamic> fields = {};

    if (originalTask.title != editedTask.title) {
      fields['title'];
    }
    if (originalTask.description != editedTask.description) {
      fields['description'];
    }
    if (originalTask.color != editedTask.color) {
      fields['color'];
    }
    if (originalTask.startDate != editedTask.startDate) {
      fields['startDate'];
    }
    if (originalTask.endDate != editedTask.endDate) {
      fields['endDate'];
    }
    if (originalTask.todoCount != editedTask.todoCount) {
      fields['todoCount'];
    }
    if (originalTask.todoList != editedTask.todoList) {
      fields['todoList'];
    }

    return fields;
  }

  String _formatDate(DateTime date) {
    var months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sept",
      "Oct",
      "Nov",
      "Dec"
    ];
    return "${months[date.month]}-${date.day.toString().padLeft(2, "0")}-${date.year}";
  }

  void _selectStartDate() {
    picker.DatePicker.showDatePicker(context,
        currentTime: startDate ?? DateTime.now(),
        minTime: DateTime.now().subtract(const Duration(days: 365)),
        maxTime: DateTime.now().add(const Duration(days: 365 * 2)),
        theme: _getThemeForDatePicker(), onConfirm: (DateTime selectedDate) {
      setState(() {
        startDate = selectedDate;
        if (endDate != null && endDate!.isBefore(selectedDate)) {
          endDate = selectedDate.add(const Duration(days: 1));
        }
      });
    });
  }

  void _selectEndDate() {
    picker.DatePicker.showDatePicker(context,
        currentTime: endDate ?? DateTime.now().add(const Duration(days: 1)),
        minTime: startDate ?? DateTime.now(),
        maxTime: DateTime.now().add(const Duration(days: 365 * 2)),
        theme: _getThemeForDatePicker(), onConfirm: (DateTime selectedDate) {
      setState(() {
        endDate = selectedDate;
      });
    });
  }

  picker.DatePickerTheme _getThemeForDatePicker() {
    final dark = HelperFunctions.isDarkMode(context);
    return picker.DatePickerTheme(
        itemStyle: Theme.of(context)
            .primaryTextTheme
            .titleLarge!
            .copyWith(color: dark ? AppColors.white : AppColors.black),
        cancelStyle: Theme.of(context).primaryTextTheme.titleMedium!.copyWith(
            color: dark ? AppColors.secondaryDark : AppColors.secondary),
        doneStyle: Theme.of(context)
            .primaryTextTheme
            .titleMedium!
            .copyWith(color: dark ? AppColors.primaryDark : AppColors.primary),
        backgroundColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight);
  }

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    final List<Color> colors = [
      dark ? AppColors.taskNeutralDark : AppColors.taskNeutralLight,
      dark ? AppColors.taskBlueDark : AppColors.taskBlueLight,
      dark ? AppColors.taskGreenDark : AppColors.taskGreenLight,
      dark ? AppColors.taskOrangeDark : AppColors.taskOrangeLight,
      dark ? AppColors.taskRedDark : AppColors.taskRedLight,
      dark ? AppColors.taskPurpleDark : AppColors.taskPurpleLight,
      dark ? AppColors.taskTealDark : AppColors.taskTealLight,
      dark ? AppColors.taskIndigoDark : AppColors.taskIndigoLight,
      dark ? AppColors.taskPinkDark : AppColors.taskPinkLight,
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Material(
                  borderRadius: BorderRadius.circular(50.r),
                  color: Colors.transparent,
                  child: Ink(
                    width: 30.w,
                    height: 30.h,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.transparent,
                    ),
                    child: InkWell(
                      radius: 40.r,
                      splashColor: dark
                          ? AppColors.greyDark.withValues(alpha: 0.5)
                          : AppColors.greyLight.withValues(alpha: 0.5),
                      splashFactory: InkSparkle.splashFactory,
                      borderRadius: BorderRadius.circular(50.r),
                      onTap: () {
                        navController.updateIndex(2);
                        Get.back();
                      },
                      child: Center(
                        child: Icon(
                          CupertinoIcons.arrow_left,
                          color: dark
                              ? AppColors.backgroundLight
                              : AppColors.backgroundDark,
                        ),
                      ),
                    ),
                  ),
                ),
                Text(
                  'Edit Task',
                  style:
                      Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
                            color: dark
                                ? AppColors.backgroundLight
                                : AppColors.backgroundDark,
                          ),
                ),
                SizedBox(
                  width: 30.w,
                )
              ]),
              SizedBox(height: 20.h),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        widget.task.title,
                        style: Theme.of(context)
                            .primaryTextTheme
                            .headlineLarge
                            ?.copyWith(
                                color: dark
                                    ? AppColors.primaryDark
                                    : AppColors.primary),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Start',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                      color: dark
                                          ? AppColors.primaryDark
                                          : AppColors.primary),
                            ),
                            SizedBox(height: 10.h),
                            Material(
                              color: dark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight,
                              borderRadius: BorderRadius.circular(20.r),
                              child: Ink(
                                width: 150.w,
                                height: 50.h,
                                decoration: BoxDecoration(
                                    color: dark
                                        ? AppColors.backgroundDark
                                        : AppColors.backgroundLight,
                                    borderRadius: BorderRadius.circular(20.r),
                                    border: Border.all(
                                        color: dark
                                            ? AppColors.greyDark
                                            : AppColors.greyLight)),
                                child: InkWell(
                                  splashColor: dark
                                      ? AppColors.greyDark.withValues(alpha: 0.5)
                                      : AppColors.greyLight.withValues(alpha: 0.5),
                                  splashFactory: InkRipple.splashFactory,
                                  onTap: () {
                                    _selectStartDate();
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Icon(CupertinoIcons.calendar_today,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      Text(_formatDate(widget.task.startDate),
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .labelMedium)
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'End',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                      color: dark
                                          ? AppColors.primaryDark
                                          : AppColors.primary),
                            ),
                            SizedBox(height: 10.h),
                            Material(
                              color: dark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight,
                              borderRadius: BorderRadius.circular(20.r),
                              child: Ink(
                                width: 150.w,
                                height: 50.h,
                                decoration: BoxDecoration(
                                    color: dark
                                        ? AppColors.backgroundDark
                                        : AppColors.backgroundLight,
                                    borderRadius: BorderRadius.circular(20.r),
                                    border: Border.all(
                                        color: dark
                                            ? AppColors.greyDark
                                            : AppColors.greyLight)),
                                child: InkWell(
                                  splashColor: dark
                                      ? AppColors.greyDark.withValues(alpha: 0.5)
                                      : AppColors.greyLight.withValues(alpha: 0.5),
                                  splashFactory: InkRipple.splashFactory,
                                  onTap: () {
                                    _selectEndDate();
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Icon(CupertinoIcons.calendar_today,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      Text(_formatDate(widget.task.endDate),
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .labelMedium)
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      'Title',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 10.h),
                    CustomTextField(
                        controller: titleController,
                        borderRadius: BorderRadius.circular(20.r),
                        hint: 'Enter Task Title'),
                    SizedBox(height: 30.h),
                    Text(
                      'Description',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 10.h),
                    CustomTextField(
                        controller: descriptionController,
                        borderRadius: BorderRadius.circular(20.r),
                        hint: 'Enter task desctiption',
                        maxLines: 15,
                        height: 200.h),
                    SizedBox(height: 30.h),
                    Text(
                      'To do List',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 10.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomIconButton(
                        onPressed: () {
                          AppSnackbar.show(context, "Not available yet");
                        },
                        icon: Icon(
                          CupertinoIcons.add,
                          color: dark
                              ? AppColors.backgroundDark
                              : AppColors.backgroundLight,
                        ),
                        height: 40.h,
                        width: 40.w,
                      ),
                    ),
                    SizedBox(height: 50.h),
                    Text(
                      'Repeat',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 10.h),
                    Padding(
                      padding: EdgeInsets.only(right: 150.w),
                      child: CustomDropdown(
                        items: const [
                          'Critical',
                          'High',
                          'Medium',
                          'Low',
                        ],
                        onChanged: (String value) => setState(() {
                          selectedPriority = value;
                        }),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      'Add Contributors',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 10.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomIconButton(
                        onPressed: () {
                          AppSnackbar.show(context, "Not available yet");
                        },
                        icon: Icon(
                          CupertinoIcons.add,
                          color: dark
                              ? AppColors.backgroundDark
                              : AppColors.backgroundLight,
                        ),
                        height: 40.h,
                        width: 40.w,
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      'Colour Palette',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 10.h),
                    SizedBox(
                      height: 160.h,
                      child: GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 5,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        children: List.generate(9, (index) {
                          final color = colors[index];

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedColor = color;
                              });
                            },
                            child: Container(
                              width: 10.w,
                              height: 10.h,
                              decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: BorderRadius.circular(30.r),
                                  border: selectedColor == color ||
                                          widget.task.color == color
                                      ? Border.all(
                                          width: widget.task.color == color
                                              ? 4.w
                                              : 2.w,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary)
                                      : null),
                            ),
                          );
                        }),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    ActionButton(
                      onTap: () {
                        
                        onSave();
                        Get.back();
                      },
                      title: 'Save',
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
