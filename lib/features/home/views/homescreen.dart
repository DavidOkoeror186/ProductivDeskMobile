import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/group/add_group.dart';
import 'package:productiv_mobile/features/home/views/widgets/assigned_tasks.dart';
import 'package:productiv_mobile/features/notification/notitfication.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/deadline_container.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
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
    String firstName = user?.displayName ?? "User";
    final dark = HelperFunctions.isDarkMode(context);
    final navController = Get.put(NavbarController());
    return Scaffold(
        body: SafeArea(
      child: ListView(children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Material(
                borderRadius: BorderRadius.circular(50.r),
                color: Colors.transparent,
                child: Ink(
                  width: 40.w,
                  height: 40.h,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: Colors.transparent),
                  child: InkWell(
                    radius: 40.r,
                    splashColor: dark
                        ? AppColors.greyDark.withOpacity(0.5)
                        : AppColors.greyLight.withOpacity(0.5),
                    splashFactory: InkSparkle.splashFactory,
                    borderRadius: BorderRadius.circular(50.r),
                    onTap: () {},
                    child: Center(
                      child: Icon(
                        LucideIcons.menu,
                        size: 26.sp,
                        color: dark
                            ? AppColors.backgroundLight
                            : AppColors.backgroundDark,
                      ),
                    ),
                  ),
                ),
              ),
              Text(
                formattedDate.isEmpty
                    ? DateFormat('EEEE, MMMM d, yyyy').format(DateTime.now())
                    : formattedDate,
                style: Theme.of(context).primaryTextTheme.titleMedium,
                textAlign: TextAlign.center,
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
                        ? AppColors.greyDark.withOpacity(0.5)
                        : AppColors.greyLight.withOpacity(0.5),
                    splashFactory: InkSparkle.splashFactory,
                    borderRadius: BorderRadius.circular(50.r),
                    onTap: () {
                      Get.to(() => const NotificationPage(),
                          transition: Transition.rightToLeftWithFade,
                          duration: const Duration(milliseconds: 500));
                    },
                    child: Icon(Iconsax.notification,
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
        SizedBox(
          height: 10.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, $firstName',
                style: Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
                    color: dark
                        ? AppColors.backgroundLight.withOpacity(0.3)
                        : AppColors.backgroundDark.withOpacity(0.3)),
              ),
              Text(
                "You've got \n4 tasks today",
                style: Theme.of(context).primaryTextTheme.headlineLarge,
                // textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                color: dark
                    ? AppColors.greyDark.withOpacity(0.1)
                    : AppColors.greyLight.withOpacity(0.1),
                iconPresent: true,
                borderRadius: BorderRadius.circular(70.r),
                hint: "Search Tasks",
                height: 50.h,
                prefixIcon: Icon(
                  Iconsax.search_normal,
                  color: dark ? AppColors.greyDark : AppColors.greyLight,
                ),
              ),
              SizedBox(height: 20.h),
              Text('My Tasks',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold, fontSize: 20)),
              SizedBox(height: 20.h),
            ],
          ),
        ),
        Container(
            height: 30.h,
            clipBehavior: Clip.none,
            child: const DeadlineContainer()),
        Container(
          clipBehavior: Clip.none,
          height: 300.h,
          child: ListView(
            padding: EdgeInsets.all(20.sp),
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            clipBehavior: Clip.none,
            children: [
              AssignedTasks(
                color:
                    dark ? AppColors.dustyRoseDark : AppColors.dustyRoseLight,
                taskName: 'Edit Worksheet',
                onPressed: () {
                  Get.toNamed(AppRouter.assignedTaskInfo);
                },
                groupName: 'LLBT',
                membersImages: const [
                  noUser,
                  noUser,
                  noUser,
                  noUser,
                  noUser,
                  noUser,
                  noUser,
                  noUser
                ],
                tasksnumber: 10,
              ),
              SizedBox(width: 10.w),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: AssignedTasks(
                  taskName: 'STEAM Kits Delivery',
                  onPressed: () {},
                  groupName: 'Wiz STEAM',
                  membersImages: const [
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser
                  ],
                  tasksnumber: 2,
                ),
              ),
              SizedBox(width: 10.w),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: AssignedTasks(
                  taskName: 'Finalize Report',
                  color:
                      dark ? AppColors.hazyBlueDark : AppColors.hazyBlueLight,
                  onPressed: () {},
                  groupName: 'Dev Team',
                  membersImages: const [
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser
                  ],
                  tasksnumber: 1,
                ),
              ),
              SizedBox(width: 10.w),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: AssignedTasks(
                  taskName: 'Create Presentation',
                  color: dark
                      ? AppColors.frostedLeafDark
                      : AppColors.frostedLeafLight,
                  onPressed: () {},
                  groupName: 'Taj Planning Team',
                  membersImages: const [noUser, noUser, noUser, noUser],
                  tasksnumber: 3,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Completed',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold, fontSize: 20)),
              SizedBox(height: 30.h),
              Align(
                alignment: Alignment.center,
                child: Text(
                  "No completed task, yet!",
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleLarge
                      ?.copyWith(
                          color: dark
                              ? AppColors.backgroundLight.withOpacity(0.3)
                              : AppColors.backgroundDark.withOpacity(0.3)),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 20.h),
              Align(
                alignment: Alignment.center,
                child: CustomIconButton(
                    icon: Icon(
                      Iconsax.people,
                      color: dark
                          ? AppColors.backgroundDark
                          : AppColors.backgroundLight,
                    ),
                    width: 50.w,
                    height: 50.h,
                    onPressed: () {
                      navController.updateIndex(1);
                    }),
              ),
              SizedBox(height: 30.h),
              Text('Admin View',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold, fontSize: 20)),
              SizedBox(height: 30.h),
              Text(
                "Uhmm, looks like you've not created any group yet!",
                style: Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
                    color: dark
                        ? AppColors.backgroundLight.withOpacity(0.3)
                        : AppColors.backgroundDark.withOpacity(0.3)),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              // ActionButton(title: "Create Group", onTap: (){})
              Align(
                alignment: Alignment.center,
                child: CustomIconButton(
                    icon: Icon(
                      Iconsax.add,
                      color: dark
                          ? AppColors.backgroundDark
                          : AppColors.backgroundLight,
                    ),
                    width: 50.w,
                    height: 50.h,
                    onPressed: () {
                      Get.to(() => const AddGroupPage(),
                          transition: Transition.downToUp,
                          duration: const Duration(milliseconds: 150));
                    }),
              )
            ],
          ),
        ),
      ]),
    ));
  }
}
