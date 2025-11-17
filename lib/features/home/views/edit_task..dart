import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart'
    as picker;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/model/task_model.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/customdropdown.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class EditTask extends StatefulWidget {
  final String taskId;
  final String tasktitle;
  final String taskDescription;
  final List<TodoModel> todoList;
  final Color taskColor;
  final DateTime? startDate;
  final DateTime? endDate;
  const EditTask(
      {super.key,
      required this.taskId,
      required this.tasktitle,
      required this.taskDescription,
      required this.todoList,
      required this.startDate,
      required this.endDate,
      required this.taskColor});

  @override
  State<EditTask> createState() => _EditTaskState();
}

class _EditTaskState extends State<EditTask> {
  DateTime? startDate;
  DateTime? endDate;
  DateTime? selecedDate;
  Color? selectedColor;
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
        currentTime: widget.startDate ?? DateTime.now(),
        maxTime: DateTime.now().add(const Duration(days: (365))),
        minTime: DateTime.now().subtract(const Duration(days: 365 * 2)),
        onConfirm: (DateTime selectedDate){

        });
  }

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    final List<Color> colors = [
      dark ? AppColors.dustyRoseDark : AppColors.dustyRoseLight,
      dark ? AppColors.oliveMistDark : AppColors.oliveMistLight,
      dark ? AppColors.dustyLavenderDark : AppColors.dustyLavenderLight,
      dark ? AppColors.warmSandDark : AppColors.warmSandLight,
      dark ? AppColors.mutedCoralDark : AppColors.mutedCoralLight,
      dark ? AppColors.softSageDark : AppColors.softSageLight,
      dark ? AppColors.hazyBlueDark : AppColors.hazyBlueLight,
      dark ? AppColors.fadedMauveDark : AppColors.fadedMauveLight,
      dark ? AppColors.powderMintDark : AppColors.powderMintLight,
      dark ? AppColors.palePeachDark : AppColors.palePeachLight,
      dark ? AppColors.cocoaMistDark : AppColors.cocoaMistLight,
      dark ? AppColors.mistyLilacDark : AppColors.mistyLilacLight,
      dark ? AppColors.duskyTealDark : AppColors.duskyTealLight,
      dark ? AppColors.smokyPlumDark : AppColors.smokyPlumLight,
      dark ? AppColors.dustBlueDark : AppColors.dustBlueLight,
      dark ? AppColors.paleButterDark : AppColors.paleButterLight,
      dark ? AppColors.frostedLeafDark : AppColors.frostedLeafLight,
      dark ? AppColors.creamClayDark : AppColors.creamClayLight,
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
                          ? AppColors.greyDark.withOpacity(0.5)
                          : AppColors.greyLight.withOpacity(0.5),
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
                        "Edit Worksheet",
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
                                      ? AppColors.greyDark.withOpacity(0.5)
                                      : AppColors.greyLight.withOpacity(0.5),
                                  splashFactory: InkRipple.splashFactory,
                                  onTap: () {
                                    picker.DatePicker.showDatePicker(
                                      context,
                                      currentTime: DateTime.now(),
                                      minTime: DateTime(1990, 01, 01),
                                      maxTime: DateTime(2030, 12, 31),
                                      theme: picker.DatePickerTheme(
                                          itemStyle: Theme.of(context)
                                              .primaryTextTheme
                                              .titleLarge!
                                              .copyWith(
                                                  color: dark
                                                      ? AppColors.white
                                                      : AppColors.black),
                                          cancelStyle: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium!
                                              .copyWith(
                                                  color: dark
                                                      ? AppColors.secondaryDark
                                                      : AppColors.secondary),
                                          doneStyle: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium!
                                              .copyWith(
                                                  color: dark
                                                      ? AppColors.primaryDark
                                                      : AppColors.primary),
                                          backgroundColor: dark
                                              ? AppColors.backgroundDark
                                              : AppColors.backgroundLight),
                                    );
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Icon(CupertinoIcons.calendar_today,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      Text(_formatDate(widget.startDate!),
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
                                      ? AppColors.greyDark.withOpacity(0.5)
                                      : AppColors.greyLight.withOpacity(0.5),
                                  splashFactory: InkRipple.splashFactory,
                                  onTap: () {
                                    picker.DatePicker.showDatePicker(
                                      context,
                                      currentTime: DateTime.now(),
                                      minTime: DateTime(1990, 01, 01),
                                      maxTime: DateTime(2030, 12, 31),
                                      theme: picker.DatePickerTheme(
                                          itemStyle: Theme.of(context)
                                              .primaryTextTheme
                                              .titleLarge!
                                              .copyWith(
                                                  color: dark
                                                      ? AppColors.white
                                                      : AppColors.black),
                                          cancelStyle: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium!
                                              .copyWith(
                                                  color: dark
                                                      ? AppColors.secondaryDark
                                                      : AppColors.secondary),
                                          doneStyle: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium!
                                              .copyWith(
                                                  color: dark
                                                      ? AppColors.primaryDark
                                                      : AppColors.primary),
                                          backgroundColor: dark
                                              ? AppColors.backgroundDark
                                              : AppColors.backgroundLight),
                                    );
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Icon(CupertinoIcons.calendar_today,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      Text(_formatDate(widget.endDate!),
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
                          Get.toNamed(AppRouter.addTodo);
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
                      child: const CustomDropdown(
                        items: [
                          'No repeat',
                          'Once a day',
                          'Once a week',
                          'Once a month',
                          'Once a year',
                          'Others'
                        ],
                        title: 'Select an Interval',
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
                          Get.toNamed(AppRouter.addContributors);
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
                      height: 270.h,
                      child: GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 5,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        children: List.generate(18, (index) {
                          final color = colors[index];
                          return GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: 10.w,
                              height: 10.h,
                              decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: BorderRadius.circular(30.r)),
                            ),
                          );
                        }),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    ActionButton(
                      onTap: () {},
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
