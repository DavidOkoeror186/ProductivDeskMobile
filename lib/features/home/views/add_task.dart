import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart'
    as picker;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/tasks/data/models/task_model.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/task_repository.dart';
import 'package:productiv_mobile/features/tasks/providers/task_notifier.dart';
import 'package:productiv_mobile/features/tasks/providers/todo_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/customdropdown.dart';
import 'package:productiv_mobile/widget/member_action_tile.dart';
import 'package:productiv_mobile/widget/textformfield.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/widget/todo_tile.dart';
import 'package:uuid/uuid.dart';

class AddTask extends ConsumerStatefulWidget {
  final String? groupId;

  const AddTask({super.key, this.groupId});

  @override
  ConsumerState<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends ConsumerState<AddTask> {
  Color? selectedColor;
  String? selectedPriority;
  DateTime? startDate;
  DateTime? endDate;
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final uuid = const Uuid();
  final navController = Get.put(NavbarController());
  OverlayEntry? todoOverlay;
  OverlayEntry? assigneesOverlay;
  final TaskRepository _repository = TaskRepository();

  void showTodoOverlay() {
    final TextEditingController todoNameController = TextEditingController();
    final dark = HelperFunctions.isDarkMode(context);
    todoOverlay = OverlayEntry(builder: (context) {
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
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.black,
                ),
              )),
          Center(
            child: Material(
              elevation: 4,
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(50.r),
              child: Container(
                width: 300.w,
                height: 260.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50.r),
                  color: dark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight,
                ),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                  child: Column(
                    children: [
                      SizedBox(height: 10.h),
                      ValueListenableBuilder(
                          valueListenable: todoNameController,
                          builder: (context, value, child) {
                            int count = value.text.length;
                            return count > 20
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomTextField(
                                          controller: todoNameController,
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(20)
                                          ],
                                          hint: 'Enter Todo...',
                                          borderColor: dark
                                              ? AppColors.warmRed
                                              : AppColors.warmRed
                                                  .withValues(alpha: 0.5)),
                                      SizedBox(height: 5.h),
                                      Text("$count/20 chaacters",
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium
                                              ?.copyWith(
                                                  color: dark
                                                      ? AppColors.warmRed
                                                      : AppColors.warmRed
                                                          .withValues(alpha: 0.5)))
                                    ],
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomTextField(
                                          controller: todoNameController,
                                          hint: 'Enter Todo...',
                                          borderColor: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      SizedBox(height: 5.h),
                                      Text("$count/20 chaacters",
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium
                                              ?.copyWith(
                                                  color: dark
                                                      ? AppColors.greyDark
                                                          .withValues(alpha: 0.5)
                                                      : AppColors.greyLight
                                                          .withValues(alpha: 0.5)
                                                          .withValues(alpha: 0.5)))
                                    ],
                                  );
                          }),
                      SizedBox(height: 20.h),
                      ActionButton(
                        title: 'Add Todo',
                        onTap: () {
                          try {
                            if (todoNameController.text.isEmpty) {
                              AppSnackbar.show(context, "Please add a title");
                              return;
                            }
                            if (todoNameController.text.length > 20) {
                              AppSnackbar.show(context,
                                  "Your todo name has more than 20 characters. Please reduce it");
                              return;
                            }
                            ref.read(todoNotifierProvider.notifier).addTodo(
                                TodoModel(
                                    id: uuid.v7(),
                                    todoName: todoNameController.text.trim()));
                            _removeOverlay();
                          } catch (e) {
                            AppSnackbar.show(context, "Error adding todo : $e");
                          }
                        },
                      ),
                      SizedBox(height: 10.h),
                      ActionButton(
                          color: dark
                              ? AppColors.greyDark.withValues(alpha: 0.4)
                              : AppColors.greyLight.withValues(alpha: 0.4),
                          title: 'Cancel',
                          onTap: () {
                            _removeOverlay();
                          })
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      );
    });
    Overlay.of(context, rootOverlay: true).insert(todoOverlay!);
  }

  void showAssigneesOverlay() {
    final dark = HelperFunctions.isDarkMode(context);
    assigneesOverlay = OverlayEntry(builder: (context) {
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
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.black,
                ),
              )),
          Center(
            child: Container(
              width: 400.w,
              height: 550.h,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: dark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 2,
                      spreadRadius: 3,
                      offset: const Offset(0, 5),
                    )
                  ]),
              child: Padding(
                  padding:
                      EdgeInsets.only(left: 20.w, right: 20.w, bottom: 5.h),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 12.h),
                          width: double.infinity,
                          height: 430.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30.r),
                              border: Border.all(
                                  color: dark
                                      ? AppColors.greyDark
                                      : AppColors.greyLight)),
                          child: Material(
                            child: ListView(
                              children: const [
                                 MemberActionTile(
                              memberName: "Ayodele John",
                              assignable: true,
                            ),
                              ],
                            ),
                          )
                        ),
                        SizedBox(height: 20.h),
                        ActionButton(
                            title: 'Assign',
                            onTap: () {
                              _removeOverlay();
                            })
                      ],
                    ),
                  )),
            ),
          )
        ],
      );
    });
    Overlay.of(context, rootOverlay: true).insert(assigneesOverlay!);
  }

  void _removeOverlay() {
    todoOverlay?.remove();
    todoOverlay = null;
    assigneesOverlay?.remove();
    assigneesOverlay = null;
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Select Date';
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month]}-${date.day.toString().padLeft(2, '0')}-${date.year}';
  }

  @override
  void initState() {
    super.initState();

    startDate = DateTime.now();
    endDate = DateTime.now().add(const Duration(days: 1));
  }

  void _selectStartDate() {
    picker.DatePicker.showDatePicker(context,
        currentTime: startDate ?? DateTime.now(),
        minTime: DateTime.now().subtract(const Duration(days: 365)),
        maxTime: DateTime.now().add(const Duration(days: 365 * 2)),
        theme: _getThemeForDatePicker(), onConfirm: (DateTime selectedDate) {
      setState(() {
        startDate = selectedDate;
        if (endDate != null &&
            (endDate!.isBefore(selectedDate) || endDate! == selectedDate)) {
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
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todoNotifier = ref.watch(todoNotifierProvider);
    final dark = HelperFunctions.isDarkMode(context);
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: dark ? Brightness.dark : Brightness.light,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarDividerColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarIconBrightness:
            dark ? Brightness.light : Brightness.dark));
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
                  'Add Task',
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
                                      Text(_formatDate(startDate),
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
                                      Text(_formatDate(endDate),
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
                    ValueListenableBuilder(
                        valueListenable: titleController,
                        builder: (context, value, child) {
                          int count = value.text.length;
                          return count > 20
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomTextField(
                                        inputFormatters: [
                                          LengthLimitingTextInputFormatter(20)
                                        ],
                                        borderColor: dark
                                            ? AppColors.warmRed
                                            : AppColors.warmRed
                                                .withValues(alpha: 0.5),
                                        controller: titleController,
                                        borderRadius:
                                            BorderRadius.circular(20.r),
                                        hint: 'Enter Task Title'),
                                    SizedBox(height: 10.h),
                                    Text(
                                      "$count/20 characters",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.warmRed
                                                  : AppColors.warmRed
                                                      .withValues(alpha: 0.5)),
                                    )
                                  ],
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomTextField(
                                        controller: titleController,
                                        borderRadius:
                                            BorderRadius.circular(20.r),
                                        hint: 'Enter Task Title'),
                                    SizedBox(height: 10.h),
                                    Text(
                                      "${value.text.length}/20 characters",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.greyDark
                                                      .withValues(alpha: 0.5)
                                                  : AppColors.greyLight
                                                      .withValues(alpha: 0.5)),
                                    ),
                                  ],
                                );
                        }),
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
                    ValueListenableBuilder(
                        valueListenable: descriptionController,
                        builder: (context, value, child) {
                          int count = value.text.length;
                          return count > 200
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomTextField(
                                        inputFormatters: [
                                          LengthLimitingTextInputFormatter(200)
                                        ],
                                        borderColor: dark
                                            ? AppColors.warmRed
                                            : AppColors.warmRed
                                                .withValues(alpha: 0.5),
                                        controller: descriptionController,
                                        borderRadius:
                                            BorderRadius.circular(20.r),
                                        hint: 'Enter task desctiption',
                                        maxLines: 15,
                                        height: 200.h),
                                    SizedBox(height: 10.h),
                                    Text(
                                      "$count/200 characters",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.warmRed
                                                  : AppColors.warmRed
                                                      .withValues(alpha: 0.5)),
                                    ),
                                  ],
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomTextField(
                                        controller: descriptionController,
                                        borderRadius:
                                            BorderRadius.circular(20.r),
                                        hint: 'Enter task description',
                                        maxLines: 15,
                                        height: 200.h),
                                    SizedBox(height: 10.h),
                                    Text(
                                      "${value.text.length}/200 characters",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.greyDark
                                                      .withValues(alpha: 0.5)
                                                  : AppColors.greyLight
                                                      .withValues(alpha: 0.5)),
                                    ),
                                  ],
                                );
                        }),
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
                          showTodoOverlay();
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
                    SizedBox(height: 10.h),
                    Column(
                      children: todoNotifier.map((todo) {
                        return Column(
                          children: [
                            TodoTile(
                              enabled: false,
                              todoTitle: todo.todoName!,
                              todoId: todo.id!,
                            ),
                            SizedBox(height: 10.h)
                          ],
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 70.h),
                    Text(
                      'Priority',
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
                      'Assignees',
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
                          showAssigneesOverlay();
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
                      height: 150.h,
                      child: GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 5,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        children: List.generate(9, (index) {
                          final Color color = colors[index];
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
                                  border: selectedColor == color
                                      ? Border.all(
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary,
                                          width: 3.w)
                                      : null,
                                  borderRadius: BorderRadius.circular(30.r)),
                            ),
                          );
                        }),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    ActionButton(
                      onTap: () {
                        print('Creating Task...');
                        if (titleController.text.isEmpty) {
                          AppSnackbar.show(context, "Please add a title");
                          return;
                        }
                        if (titleController.text.length > 20 ||
                            descriptionController.text.length > 200) {
                          AppSnackbar.show(
                              context, "Reduce title of description text ");
                          return;
                        }
                        if (descriptionController.text.isEmpty) {
                          AppSnackbar.show(context,
                              "Please add a short descritption of your task");
                          return;
                        }
                        if (todoNotifier.isEmpty) {
                          AppSnackbar.show(context, "Add a todo");
                          return;
                        }

                        if (selectedPriority == null) {
                          AppSnackbar.show(context, "No task prioity",
                              undo: true,
                              title: 'Set to Critical',
                              onPressed: () => setState(() {
                                    selectedPriority = 'Critical';
                                    AppSnackbar.show(
                                        context, "Priority set to 'Critical'");
                                  }));
                          return;
                        }

                        final id = _repository.generateTaskId();
                        ref
                            .read(taskNotifierProvider.notifier)
                            .addTask(TaskModel(
                              groupId: widget.groupId,
                              id: id,
                              title: titleController.text.trim(),
                              description: descriptionController.text.trim(),
                              color: selectedColor ??
                                  (dark
                                      ? AppColors.backgroundLight
                                      : AppColors.backgroundDark),
                              startDate: startDate!,
                              endDate: endDate!,
                              completedAt: DateTime.now(),
                              todoCount: todoNotifier.length,
                              todoList: todoNotifier.toList(),
                              createdAt: DateTime.now(),
                              priority: selectedPriority,
                              updatedAt: DateTime.now(),
                            ));
                        print(
                            'Task Created: ${titleController.text.trim()}, Priority: $selectedPriority, Todos: ${todoNotifier.length}');

                        Get.back();
                      },
                      title: 'Create Task',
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
