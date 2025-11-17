import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:productiv_mobile/features/home/views/assignedtomepage.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/horizontal_date_picker.dart';

class MemberTaskScreen extends StatefulWidget {
  const MemberTaskScreen({super.key});

  @override
  State<MemberTaskScreen> createState() => _MemberTaskScreenState();
}

class _MemberTaskScreenState extends State<MemberTaskScreen> {
  String formattedDate = '';
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _updateDate();
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _updateDate();
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
  }

  void _updateDate() {
    final DateTime now = DateTime.now();
    final newFormattedDate = DateFormat('MMMM, yyyy').format(now);
    if (mounted && newFormattedDate != formattedDate) {
      setState(() {
        formattedDate = newFormattedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {},
                      child: SizedBox(
                        width: 170.w,
                        height: 60.h,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(
                              CupertinoIcons.calendar_today,
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary,
                            ),
                            SizedBox(width: 10.w),
                            Text(
                              formattedDate.isEmpty
                                  ? DateFormat('MMMM, yyyy')
                                      .format(DateTime.now())
                                  : formattedDate,
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.toNamed(AppRouter.addTask);
                      },
                      child: Container(
                        width: 130.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color:
                              dark ? AppColors.primaryDark : AppColors.primary,
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(
                                CupertinoIcons.add,
                                color: dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight,
                              ),
                              Text(
                                'Add Task',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontSize: 20,
                                      color: dark
                                          ? AppColors.backgroundDark
                                          : AppColors.backgroundLight,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              HorizontalDatePicker(initialDate: DateTime.now(), color: Colors.pink,),
              Expanded(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                  child: Column(
                    children: [
                      Expanded(
                        child: DefaultTabController(
                          length: 2,
                          child: Column(
                            children: [
                              TabBar(
                                dividerColor: Colors.transparent,
                                labelColor: dark
                                    ? AppColors.primaryDark
                                    : AppColors.primary,
                                unselectedLabelColor: dark
                                    ? AppColors.greyDark
                                    : AppColors.greyLight,
                                indicatorPadding:
                                    EdgeInsets.only(left: 30.w, right: 30.w),
                                indicatorColor: dark
                                    ? AppColors.primaryDark
                                    : AppColors.primary,
                                tabs: [
                                  Tab(
                                    child: Text(
                                      'Assigned to Me',
                                      style: TextStyle(fontSize: 18.sp),
                                    ),
                                  ),
                                  Tab(
                                    child: Text(
                                      'Created by Me',
                                      style: TextStyle(fontSize: 18.sp),
                                    ),
                                  ),
                                ],
                              ),
                             
                              const Expanded(
                                child: TabBarView(
                                  children: [
                                    AssignedToMePage(),
                                    Center(
                                      child: Text('No task created yet'),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
