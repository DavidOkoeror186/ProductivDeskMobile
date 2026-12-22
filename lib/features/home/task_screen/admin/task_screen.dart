import 'dart:async';
import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/enums/group_role.dart';
import 'package:productiv_mobile/features/group/group_settings.dart';
import 'package:productiv_mobile/features/group/view_members.dart';
import 'package:productiv_mobile/features/home/task_screen/all_tasks.dart';
import 'package:productiv_mobile/features/tasks/providers/auth_provider.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/horizontal_date_picker.dart';

class TaskScreen extends ConsumerStatefulWidget {
  final String? groupName;
  final String groupId;
  final File? groupIcon;
  final int? membersCount;
  final Color? color;
  final String? groupCode;
  final List<dynamic>? admins;
  final List<dynamic>? members;

  const TaskScreen({
    super.key,
    this.groupName,
    this.groupCode,
    this.groupIcon,
    this.membersCount,
    this.admins,
    this.members,
    this.color,
    required this.groupId,
  });

  @override
  ConsumerState<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends ConsumerState<TaskScreen> {
  String formattedDate = '';
  Timer? _timer;

  GroupRole getUserRole(String? uid) {
    if (uid == null) return GroupRole.guest;
    final admins = widget.admins ?? const <String>[];
    final members = widget.members ?? const <String>[];
    if (admins.contains(uid)) {
      return GroupRole.admin;
    } else if (members.contains(uid)) {
      return GroupRole.member;
    }
    return GroupRole.guest;
  }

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
    final uid = ref.read(authProvider.notifier).uid;
    final role = getUserRole(uid);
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
                                    : const AssetImage(noUser) as ImageProvider,
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: AutoSizeText(
                                  maxLines: 1,
                                  widget.groupName!,
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .headlineMedium
                                      ?.copyWith(color: widget.color!),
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
                            LucideIcons.ellipsisVertical,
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
                                        role == GroupRole.admin
                                            ? "Group settings"
                                            : "Group Info",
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
                                      Text(
                                          role == GroupRole.admin
                                              ? 'Delete group'
                                              : 'Request Removal',
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium
                                              ?.copyWith(
                                                  color: dark
                                                      ? AppColors.warmRed
                                                      : AppColors.warmRed
                                                          .withValues(alpha: 0.8))),
                                    ],
                                  )),
                            ];
                          },
                          onSelected: (value) {
                            switch (value) {
                              case "Group settings":
                                Get.to(
                                    () => GroupSettingsPage(
                                        groupId: widget.groupId,
                                          membersCount: widget.membersCount,
                                          admins: widget.admins,
                                          members: widget.members,
                                          groupCode: widget.groupCode!,
                                          groupName: widget.groupName!,
                                          groupColor: widget.color!),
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
                                width: 200.w,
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
                                        ? AppColors.greyDark.withValues(alpha: 0.2)
                                        : AppColors.greyLight.withValues(alpha: 0.2),
                                    splashFactory: InkRipple.splashFactory,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          const Icon(LucideIcons.users),
                                          SizedBox(width: 20.w),
                                          Text(
                                            widget.membersCount.toString(),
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
                        const Icon(LucideIcons.crown)
                      ],
                    ),
                  ],
                ),
              ),
              HorizontalDatePicker(
                initialDate: DateTime.now(),
                color: widget.color!,
              ),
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
                                      child: Text('All Tasks',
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
                                        'My Tasks',
                                        style: TextStyle(fontSize: 18.sp),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Expanded(
                                  child: TabBarView(children: [
                                AllTasks(
                                    groupId: widget.groupId), // Remove Builder
                                const Center(
                                  child: Text('No task completed yet'),
                                ),
                                const Center(
                                  child: Text('No task completed yet'),
                                ),
                                // const AssignedToMePage(), // Remove Builder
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
        LucideIcons.settings,
        color: dark ? AppColors.backgroundLight : AppColors.backgroundDark,
      );
    case "Delete group":
      return Icon(LucideIcons.trash2,
          color: dark ? AppColors.warmRed : AppColors.warmRed.withValues(alpha: 0.8));
    default:
      return Container();
  }
}
