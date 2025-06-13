import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart'
    as picker;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/customdropdown.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class EditTask extends StatelessWidget {
  const EditTask({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? AppColors.primaryDark : AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      navController.updateIndex(2);
                      Get.back();
                    },
                    child: Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: AppColors.backgroundLight,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Icon(CupertinoIcons.arrow_left,
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary)),
                  ),
                  Text(
                    'Edit Task',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleLarge
                        ?.copyWith(
                            color: dark
                                ? AppColors.backgroundDark
                                : AppColors.backgroundLight),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    width: 30.w,
                  )
                ],
              ),
            ),
            SizedBox(height: 40.h),
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: dark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.r),
                      topRight: Radius.circular(50.r)),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                      bottom: 30.h, left: 30.w, right: 30.w, top: 40.h),
                  child: ListView(
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Edit WorkSheet',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .displaySmall
                              ?.copyWith(
                                  color: dark
                                      ? AppColors.primaryDark
                                      : AppColors.primary,
                                  fontWeight: FontWeight.w600),
                        ),
                      ),
                      SizedBox(height: 10.h),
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
                              GestureDetector(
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
                                child: Container(
                                  width: 170.w,
                                  height: 50.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: Colors.grey)),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Icon(CupertinoIcons.calendar_today,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      Text('May-01-2025',
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .labelMedium)
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                              GestureDetector(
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
                                child: Container(
                                  width: 170.w,
                                  height: 50.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: Colors.grey)),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Icon(CupertinoIcons.calendar_today,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      Text('May-01-2025',
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .labelMedium)
                                    ],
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
                      const CustomTextField(hint: 'Enter Task Title'),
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
                          ], title: 'Select an Interval',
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
                      ActionButton(
                        onTap: () {},
                        title: 'Create Task',
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
