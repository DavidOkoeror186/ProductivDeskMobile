import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/features/home/views/widgets/members_list.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class AssignedTasks extends StatelessWidget {
  final String taskName;
  final VoidCallback onPressed;
  final String groupName;
  final Color? color;
  final int tasksnumber; // Assuming a fixed number of tasks for simplicity

  final List<String> membersImages;
  const AssignedTasks(
      {super.key,
      required this.taskName,
      required this.onPressed,
      required this.groupName,
      required this.membersImages,
      this.color,
      required this.tasksnumber});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(20.r),
      child: Ink(
        width: 170.w,
        height: 300.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),

          color: color ??
              (dark ? AppColors.backgroundDark : AppColors.backgroundLight),
          // color: dark ? AppColors.primaryDark : AppColors.primary,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(20.r),
          splashColor: dark
              ? AppColors.greyDark.withOpacity(0.5)
              : AppColors.greyLight.withOpacity(0.5),
          onTap: onPressed,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                        child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        groupName,
                        style: Theme.of(context)
                            .primaryTextTheme
                            .titleLarge
                            ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: dark
                                    ? AppColors.backgroundLight
                                    : AppColors.backgroundDark),
                      ),
                    )),
                    SizedBox(width: 10.w),
                    SizedBox(
                      width: 30.w,
                      height: 30.h,
                      child: Image.asset(
                        dark ? groupDark : groupLight,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                MembersList(
                    membersImages: membersImages, maxVisible: 4, color: color),
                SizedBox(height: 10.h),
                Flexible(
                    child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(taskName,
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleLarge
                          ?.copyWith(
                            color: dark
                                ? AppColors.backgroundLight
                                : AppColors.backgroundDark,
                          )),
                )),
                SizedBox(height: 10.h),
                Text(
                    tasksnumber > 1
                        ? "$tasksnumber Tasks"
                        : "$tasksnumber Task",
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleMedium
                        ?.copyWith(
                          color: dark
                              ? AppColors.backgroundLight.withOpacity(0.7)
                              : AppColors.backgroundDark.withOpacity(0.7),
                        )),
                SizedBox(height: 15.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text("50%",
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                            color: color == null
                                ? (dark
                                    ? AppColors.backgroundLight
                                    : AppColors.backgroundDark)
                                : (dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight),
                          )),
                ),
                LayoutBuilder(builder: (context, constraint) {
                  double progress = 0.5;
                  double nodeX =
                      (progress.clamp(0.0, 1.0)) * constraint.maxWidth;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 7.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.r),
                        
                        ),
                        child: LinearProgressIndicator(
                        
                            borderRadius: BorderRadius.circular(20.r),
                            value: 0.5,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                color == null
                                    ? (dark
                                        ? AppColors.backgroundLight
                                        : AppColors.backgroundDark)
                                    : (dark
                                        ? AppColors.backgroundDark
                                        : AppColors.backgroundLight)),
                            backgroundColor: color == null
                                ? (dark
                                    ? AppColors.backgroundLight.withOpacity(0.4)
                                    : AppColors.backgroundDark.withOpacity(0.4))
                                : (dark
                                    ? AppColors.backgroundDark.withOpacity(0.4)
                                    : AppColors.backgroundLight
                                        .withOpacity(0.4))),
                      ),
                      Positioned(
                        left: nodeX-5,
                        top: -4,
                          child: Container(
                        width: 16.w,
                        height: 16.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                            color: color == null
                                ? (dark
                                    ? AppColors.backgroundLight
                                    : AppColors.backgroundDark)
                                : (dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight),
                            border: Border.all(
                              color: color == null
                                  ? (dark
                                      ? AppColors.backgroundDark
                                      : AppColors.backgroundLight)
                                  : (dark
                                      ? AppColors.backgroundLight
                                      : AppColors.backgroundDark),
                                      width: 1.w
                            )),
                      ))
                    ],
                  ); // Placeholder, replace with your widget using nodeX if needed
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
