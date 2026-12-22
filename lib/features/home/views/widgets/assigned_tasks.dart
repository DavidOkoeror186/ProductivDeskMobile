import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/features/home/views/widgets/members_list.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class AssignedTasks extends StatefulWidget {
  //final VoidCallback onPressed;
  final String groupName;
  final Color color;
  final int tasksnumber;
  final bool isGrid;

  // final List<String> membersImages;
  const AssignedTasks(
      {super.key,
      required this.isGrid,
      // required this.onPressed,
      required this.groupName,
      // required this.membersImages,
      required this.color,
      required this.tasksnumber});

  @override
  State<AssignedTasks> createState() => _AssignedTasksState();
}

class _AssignedTasksState extends State<AssignedTasks> {
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return widget.isGrid
        ? GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              height: 153.h,
              decoration: BoxDecoration(
                  // boxShadow: [
                  //   BoxShadow(
                  //       blurRadius: 25.r,
                  //       color: AppColors.backgroundDark.withOpacity(0.5),
                  //       offset: const Offset(0, 0),
                  //       spreadRadius: 5.r)
                  // ],
                  border: Border.all(
                      color: dark
                          ? AppColors.backgroundLight.withValues(alpha: 0.1)
                          : AppColors.backgroundDark.withValues(alpha: 0.1)),
                  borderRadius: BorderRadius.circular(30.r),
                  color: dark
                      ? AppColors.backgroundLight.withValues(alpha: 0.05)
                      : AppColors.backgroundDark.withValues(alpha: 0.05)),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 25.r,
                          backgroundImage: const AssetImage(noUser),
                        ),
                        AutoSizeText(widget.groupName,
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                )),
                        SizedBox(height: 10.h),
                        Text(
                            widget.tasksnumber > 1
                                ? "${widget.tasksnumber} tasks today"
                                : "${widget.tasksnumber} task today",
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.greyDark
                                        : AppColors.greyLight)),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    SizedBox(
                      width: 70.w,
                      height: 70.h,
                      child: Center(
                        child: Stack(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              height: double.infinity,
                              child: CircularProgressIndicator(
                                  strokeWidth: 7.w,
                                  value: 0.63,
                                  backgroundColor: dark
                                      ? AppColors.backgroundLight
                                          .withValues(alpha: 0.4)
                                      : AppColors.backgroundDark
                                          .withValues(alpha: 0.4),
                                  valueColor:
                                      AlwaysStoppedAnimation(widget.color)),
                            ),
                            Center(
                              child: Text(
                                '63%',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .titleLarge,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Expanded(
                      child: Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 10.h),
                            Container(
                              width: double.infinity,
                              height: 1.h,
                              decoration: BoxDecoration(
                                  color: dark
                                      ? AppColors.backgroundLight.withValues(alpha: 0.1)
                                      : AppColors.backgroundDark
                                          .withValues(alpha: 0.1)),
                            ),
                            SizedBox(height: 10.h),
                            MembersList(
                                isGrid: widget.isGrid,
                                mainWidth: 130.w,
                                avatarHeight: 30.h,
                                avatarWidth: 30.h,
                                color: widget.color,
                                names: const [
                                  'Adeolu Aina',
                                  'Alfed Rewane',
                                  'David Okoeror',
                                  'Chukwurah Praise',
                                  'Blossom Okoeror'
                                ],
                                membersImages: const [
                                  noUser,
                                  noUser,
                                  noUser,
                                  noUser,
                                  noUser,
                                ],
                                maxVisible: 3),
                            SizedBox(width: 5.w),
                            Text(
                              '5 members',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(
                                      color: dark
                                          ? AppColors.greyDark
                                          : AppColors.greyLight),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ))
        : GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              height: 190.h,
              decoration: BoxDecoration(
                  // boxShadow: [
                  //   BoxShadow(
                  //       blurRadius: 25.r,
                  //       color: AppColors.backgroundDark.withOpacity(0.5),
                  //       offset: const Offset(0, 0),
                  //       spreadRadius: 5.r)
                  // ],
                  border: Border.all(
                      color: dark
                          ? AppColors.backgroundLight.withValues(alpha: 0.1)
                          : AppColors.backgroundDark.withValues(alpha: 0.1)),
                  borderRadius: BorderRadius.circular(30.r),
                  color: dark
                      ? AppColors.backgroundLight.withValues(alpha: 0.05)
                      : AppColors.backgroundDark.withValues(alpha: 0.05)),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 200.w,
                          height: 70.h,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 15.r,
                                    backgroundImage: const AssetImage(noUser),
                                  ),
                                  SizedBox(width: 10.w),
                                  AutoSizeText(widget.groupName,
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          )),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                  widget.tasksnumber > 1
                                      ? "${widget.tasksnumber} tasks today"
                                      : "${widget.tasksnumber} task today",
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium
                                      ?.copyWith(
                                          color: dark
                                              ? AppColors.greyDark
                                              : AppColors.greyLight)),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 50.w,
                          height: 50.h,
                          child: Center(
                            child: Stack(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  height: double.infinity,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 7.w,
                                      value: 0.63,
                                      backgroundColor: dark
                                          ? AppColors.backgroundLight
                                              .withValues(alpha: 0.4)
                                          : AppColors.backgroundDark
                                              .withValues(alpha: 0.4),
                                      valueColor:
                                          AlwaysStoppedAnimation(widget.color)),
                                ),
                                Center(
                                  child: Text(
                                    '63%',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10.h),
                          Container(
                            width: double.infinity,
                            height: 1.h,
                            decoration: BoxDecoration(
                                color: dark
                                    ? AppColors.backgroundLight.withValues(alpha: 0.1)
                                    : AppColors.backgroundDark
                                        .withValues(alpha: 0.1)),
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              MembersList(
                                  isGrid: widget.isGrid,
                                  color: widget.color,
                                  names: const [
                                    'Adeolu Aina',
                                    'Alfed Rewane',
                                    'David Okoeror',
                                    'Chukwurah Praise',
                                    'Blossom Okoeror'
                                  ],
                                  membersImages: const [
                                    noUser,
                                    noUser,
                                    noUser,
                                    noUser,
                                    noUser,
                                  ],
                                  maxVisible: 3),
                              Text(
                                '5 members',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .titleMedium
                                    ?.copyWith(
                                        color: dark
                                            ? AppColors.greyDark
                                            : AppColors.greyLight),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ));
  }
}
