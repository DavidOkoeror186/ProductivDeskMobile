import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/home/views/widgets/assigned_tasks.dart';
import 'package:productiv_mobile/features/notification/notitfication.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/deadline_container.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class Homescreen extends ConsumerStatefulWidget {
  const Homescreen({super.key});

  @override
  ConsumerState<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends ConsumerState<Homescreen> {
  String formattedDate = '';
  Timer? _timer;
  bool isGrid = false;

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
    final newFormattedDate = DateFormat("EEEE, MMMM d, yyyy").format(now);
    if (mounted && newFormattedDate != formattedDate) {
      setState(() {
        formattedDate = newFormattedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;
    String displayName = user?.displayName ?? "User";
    List<String> parts = displayName.split(' ');
    String firstName = parts[0];
    final dark = HelperFunctions.isDarkMode(context);
    final navController = Get.put(NavbarController());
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
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 10.h, left: 10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 100.w,
                  width: 250.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          navController.updateIndex(2);
                        },
                        child: CircleAvatar(
                          radius: 24.r,
                          backgroundImage: const AssetImage(noUser),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Good morning!',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.italic,
                                      color: dark
                                          ? AppColors.backgroundLight
                                          : AppColors.backgroundDark),
                            ),
                            Text(
                              firstName,
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleLarge
                                  ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: dark
                                          ? AppColors.backgroundLight
                                          : AppColors.backgroundDark),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Material(
                  borderRadius: BorderRadius.circular(50.r),
                  color: Colors.transparent,
                  child: Ink(
                    width: 40.w,
                    height: 40.h,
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
                        Get.to(() => const NotificationPage(),
                            transition: Transition.rightToLeftWithFade,
                            duration: const Duration(milliseconds: 500));
                      },
                      child: Icon(LucideIcons.bell,
                          size: 24.sp,
                          color: dark
                              ? AppColors.backgroundLight
                              : AppColors.backgroundDark),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Column(children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
                    width: double.infinity,
                    height: 105.h,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: dark
                              ? [
                                  AppColors.primaryDark,
                                  AppColors.primaryDark.withValues(alpha: 0.3),
                                ]
                              : [
                                  AppColors.primary.withValues(alpha: 0.7),
                                  AppColors.primary,
                                ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.2),
                              blurRadius: 25.r,
                              spreadRadius: 5.r,
                              offset: const Offset(0, 0))
                        ],
                        borderRadius: BorderRadius.circular(30.r),
                        border: Border.all(
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text("Today's Focus",
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .titleMedium
                                    ?.copyWith(
                                        color: dark
                                            ? AppColors.backgroundDark
                                            : AppColors.backgroundLight)),
                            Text("28 tasks",
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: dark
                                            ? AppColors.backgroundDark
                                            : AppColors.backgroundLight))
                          ],
                        ),
                        Container(
                          width: 70.w,
                          height: 70.h,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: dark
                                      ? AppColors.primary
                                      : AppColors.primaryDark,
                                  width: 2.w),
                              color: dark
                                  ? AppColors.primary.withValues(alpha: 0.5)
                                  : AppColors.primaryDark.withValues(alpha: 0.5),
                              shape: BoxShape.circle),
                          child: Center(
                            child: Icon(
                              LucideIcons.clock,
                              color: dark
                                  ? AppColors.primary
                                  : AppColors.primaryDark,
                              size: 40.sp,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 15.h),
                  CustomTextField(
                    color: dark
                        ? AppColors.greyDark.withValues(alpha: 0.1)
                        : AppColors.greyLight.withValues(alpha: 0.1),
                    iconPresent: true,
                    borderRadius: BorderRadius.circular(70.r),
                    hint: "Search Tasks",
                    height: 50.h,
                    prefixIcon: Icon(
                      LucideIcons.search,
                      color: dark ? AppColors.greyDark : AppColors.greyLight,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.h),
            Container(
                height: 30.h,
                clipBehavior: Clip.none,
                child: const DeadlineContainer()),
            SizedBox(height: 15.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  // Toggle button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Your Groups',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isGrid = !isGrid;
                          });
                        },
                        child: Icon(
                          isGrid
                              ? LucideIcons.list
                              : LucideIcons.layoutGrid,
                          size: 24.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  SizedBox(
                    height: 345.h,
                    child: isGrid
                        ? GridView.builder(
                          itemCount: 8,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10.w,
                                    crossAxisSpacing: 10.h,
                                    childAspectRatio: 0.48),
                            itemBuilder: (context, index) {
                              return AssignedTasks(
                                  isGrid: isGrid,
                                  groupName: 'Group $index',
                                  color: colors[index],
                                  tasksnumber: index);
                            })
                        : ListView.builder(
                            shrinkWrap: true,
                            itemCount: 8,
                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  AssignedTasks(
                                    tasksnumber: index,
                                    groupName: 'Group $index',
                                    color: colors[index],
                                    isGrid: isGrid,
                                  ),
                                  SizedBox(height: 10.h)
                                ],
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ]),
        ],
      ),
    ));
  }
}
