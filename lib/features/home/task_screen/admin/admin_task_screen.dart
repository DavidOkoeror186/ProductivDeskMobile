import 'dart:async';
import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:productiv_mobile/features/home/task_screen/all_tasks.dart';
import 'package:productiv_mobile/features/group/group_settings.dart';
import 'package:productiv_mobile/features/group/view_members.dart';
import 'package:productiv_mobile/features/home/views/assignedtomepage.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/horizontal_date_picker.dart';

class AdminTaskScreen extends StatefulWidget {
  final String groupName;
  final File? groupIcon;
  final int members;
  final Color?color;
  
  const AdminTaskScreen(
      {super.key,
      required this.groupName,
      this.groupIcon,
      required this.members,
      required this.color
      });

  @override
  State<AdminTaskScreen> createState() => _AdminTaskScreenState();
}

class _AdminTaskScreenState extends State<AdminTaskScreen> {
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
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 200.w,
                          child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 20.r,
                                    backgroundImage: widget.groupIcon != null
                                        ? FileImage(widget.groupIcon!)
                                        : const AssetImage(noUser)
                                            as ImageProvider,
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded( 
                                    child: AutoSizeText(
                                      maxLines: 1,
                                      widget.groupName,
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              color: widget.color!),
                                    ),
                                  ),
                                ],
                              ),
                        ),
                            PopupMenuButton<String>(
                          borderRadius: BorderRadius.circular(30.r),
                          color: dark
                              ? AppColors.backgroundDark
                              : AppColors.backgroundLight,
                          icon: Icon(
                            Icons.more_vert_outlined,
                            color: dark
                                ? AppColors.backgroundLight
                                : AppColors.backgroundDark,
                          ),
                          offset: const Offset(0, 50),
                          itemBuilder: (context) {
                            return <PopupMenuEntry<String>>[
                              PopupMenuItem(
                                  value: "Group settings",
                                  child: Row(
                                    children: [
                                      _getIconType(context, "Group settings"),
                                      SizedBox(width: 20.w),
                                      Text(
                                        "Group settings",
                                        style: Theme.of(context)
                                            .primaryTextTheme
                                            .titleMedium
                                            ?.copyWith(
                                                color: dark
                                                    ? AppColors.backgroundLight
                                                    : AppColors.backgroundDark),
                                      ),
                                    ],
                                  )),
                              PopupMenuItem(
                                  value: "Delete group",
                                  child: Row(
                                    children: [
                                      _getIconType(context, "Delete group"),
                                      SizedBox(width: 20.w),
                                      Text('Delete group',
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium
                                              ?.copyWith(
                                                  color: dark
                                                      ? AppColors.warmRed
                                                      : AppColors.warmRed
                                                          .withOpacity(0.8))),
                                    ],
                                  )),
                            ];
                          },
                          onSelected: (value) {
                            switch (value) {
                              case "Group settings":
                                Get.to(() => const GroupSettingsPage(),
                                    transition: Transition.downToUp,
                                    duration:
                                        const Duration(milliseconds: 400));
                              case "Delete group":
                            }
                          },
                        )
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Material(
                              borderRadius: BorderRadius.circular(20.r),
                              child: Ink(
                                width: 80.w,
                                height: 40.h,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.r),
                                    color: Colors.transparent),
                                child: InkWell(
                                    borderRadius: BorderRadius.circular(20.r),
                                    onTap: () {
                                      Get.to(() => const ViewMembers(),
                                          transition:
                                              Transition.rightToLeftWithFade,
                                          duration: const Duration(
                                              milliseconds: 1000));
                                    },
                                    splashColor: dark
                                        ? AppColors.greyDark.withOpacity(0.2)
                                        : AppColors.greyLight.withOpacity(0.2),
                                    splashFactory: InkRipple.splashFactory,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          const Icon(Iconsax.people5),
                                          SizedBox(width: 20.w),
                                          Text(
                                            widget.members.toString(),
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium,
                                          )
                                        ],
                                      ),
                                    )),
                              ),
                            ),
                          ],
                        ),
                        const Icon(Iconsax.medal_star5)
                      ],
                    ),
                  ],
                ),
              ),
              HorizontalDatePicker(initialDate: DateTime.now(), color: widget.color!,),
              Expanded(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                  child: Column(
                    children: [
                      Expanded(
                        child: DefaultTabController(
                          length: 3,
                          child: Column(
                            children: [
                              TabBar(
                                dividerColor: Colors.transparent,
                                labelColor: widget.color,
                                unselectedLabelColor: dark
                                    ? AppColors.greyDark
                                    : AppColors.greyLight,
                                indicatorPadding:
                                    EdgeInsets.only(left: 20.w, right: 20.w),
                                indicatorColor: widget.color,
                                tabs: [
                                  Tab(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text('My Tasks',
                                          style: TextStyle(fontSize: 18.sp)),
                                    ),
                                  ),
                                  Tab(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        'Completed',
                                        style: TextStyle(fontSize: 18.sp),
                                      ),
                                    ),
                                  ),
                                  Tab(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        'All Tasks',
                                        style: TextStyle(fontSize: 18.sp),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const Expanded(
                                  child: TabBarView(children: [
                                AssignedToMePage(),
                                Center(
                                  child: Text('No task completed yet'),
                                ),
                                AllTasks()
                              ])),
                            ],
                          ),
                        ),
                      )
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

Widget _getIconType(BuildContext context, String value) {
  final dark = HelperFunctions.isDarkMode(context);
  switch (value) {
    case "Group settings":
      return Icon(
        Iconsax.setting,
        color: dark ? AppColors.backgroundLight : AppColors.backgroundDark,
      );
    case "Delete group":
      return Icon(Iconsax.trash,
          color: dark ? AppColors.warmRed : AppColors.warmRed.withOpacity(0.8));
    default:
      return Container();
  }
}
