import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/group_repository.dart';
import 'package:productiv_mobile/provider/group_notifier.dart';
import 'package:productiv_mobile/provider/removal_request_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textbutton.dart';

class RemovalRequestsPage extends ConsumerStatefulWidget {
  final String groupId;
  final List<String> uid;
  const RemovalRequestsPage({
    super.key,
    required this.groupId,
    required this.uid,
  });

  @override
  ConsumerState<RemovalRequestsPage> createState() =>
      _RemovalRequestsPageState();
}

class _RemovalRequestsPageState extends ConsumerState<RemovalRequestsPage> {
  final GroupRepository _repository = GroupRepository();

  @override
  Widget build(BuildContext context) {
    print("Removal requests : ${widget.uid.length}");
    final random = Random.secure();
    final dark = HelperFunctions.isDarkMode(context);
    final removalRequestNotifier = ref.watch(removalRequestNotifierProvider);
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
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
        resizeToAvoidBottomInset: false,
        key: scaffoldKey,
        body: SafeArea(
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Material(
                        borderRadius: BorderRadius.circular(50.r),
                        color: Colors.transparent,
                        child: Ink(
                          width: 60.w,
                          height: 60.h,
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.transparent),
                          child: InkWell(
                            radius: 60.r,
                            splashColor: dark
                                ? AppColors.greyDark.withValues(alpha: 0.5)
                                : AppColors.greyLight.withValues(alpha: 0.5),
                            splashFactory: InkSparkle.splashFactory,
                            borderRadius: BorderRadius.circular(50.r),
                            onTap: () {
                              Get.back();
                            },
                            child: Center(
                              child: Icon(
                                LucideIcons.arrowLeft,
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
                        "Removal Requests",
                        style: Theme.of(context)
                            .primaryTextTheme
                            .titleLarge
                            ?.copyWith(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        width: 40.w,
                      )
                    ],
                  ),
                  Expanded(
                      child: removalRequestNotifier.when(
                          loading: () => Center(
                                child: SizedBox(
                                  height: 30.h,
                                  width: 30.w,
                                  child: CircularProgressIndicator(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 5.h, horizontal: 5.w),
                                    strokeWidth: 4.w,
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary,
                                  ),
                                ),
                              ),
                          data: (requests) {
                            if (requests.isEmpty) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      LucideIcons.inbox,
                                      size: 50.sp,
                                      color: dark
                                          ? AppColors.primaryDark
                                          : AppColors.primary,
                                    ),
                                    SizedBox(height: 10.h),
                                    Text(
                                      "No pending removal requests",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium,
                                    ),
                                  ],
                                ),
                              );
                            }
                            return ListView.builder(
                                itemCount: requests.length,
                                itemBuilder: (context, index) {
                                  return Container(
                                      width: double.infinity,
                                      height: 180.h,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15.w, vertical: 12.h),
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 5.w, vertical: 12.h),
                                      decoration: BoxDecoration(
                                          color: dark
                                              ? AppColors.backgroundDark
                                              : AppColors.backgroundLight,
                                          borderRadius:
                                              BorderRadius.circular(12.r),
                                          boxShadow: [
                                            BoxShadow(
                                              color: dark
                                                  ? AppColors.greyDark
                                                      .withValues(alpha: 0.5)
                                                  : AppColors.greyLight
                                                      .withValues(alpha: 0.5),
                                              blurRadius: 4.r,
                                              offset: Offset(0, 2.h),
                                            )
                                          ]),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CircleAvatar(
                                            radius: 20.r,
                                            backgroundColor: colors[
                                                random.nextInt(colors.length)],
                                            child: Text(
                                              requests[index]
                                                  .userId[0]
                                                  .toUpperCase(),
                                              style: Theme.of(context)
                                                  .primaryTextTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: dark
                                                        ? AppColors
                                                            .backgroundLight
                                                        : AppColors
                                                            .backgroundDark,
                                                  ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 12.w,
                                          ),
                                          SizedBox(
                                            height: double.infinity,
                                            width: 200.w,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Text(
                                                  requests[index].userId,
                                                  style: Theme.of(context)
                                                      .primaryTextTheme
                                                      .titleMedium
                                                      ?.copyWith(
                                                        color: dark
                                                            ? AppColors
                                                                .primaryDark
                                                            : AppColors.primary,
                                                      ),
                                                ),
                                                Text(
                                                  "Requested to be removed",
                                                  style: Theme.of(context)
                                                      .primaryTextTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        color: dark
                                                            ? AppColors.greyDark
                                                            : AppColors
                                                                .greyLight,
                                                      ),
                                                ),
                                                Row(
                                                  children: [
                                                    Icon(
                                                      LucideIcons.clock,
                                                      size: 16.sp,
                                                      color: dark
                                                          ? AppColors.greyDark
                                                          : AppColors.greyLight,
                                                    ),
                                                    SizedBox(width: 2.w),
                                                    Text(
                                                      "5hrs ago",
                                                      style: Theme.of(context)
                                                          .primaryTextTheme
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color: dark
                                                                ? AppColors
                                                                    .greyDark
                                                                : AppColors
                                                                    .greyLight,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5.h,
                                                ),
                                                SizedBox(
                                                  height: 30.h,
                                                  width: double.infinity,
                                                  child: ActionButton(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10.r),
                                                    color: dark
                                                        ? AppColors.taskRedDark
                                                        : AppColors
                                                            .taskRedLight,
                                                    title: "Remove",
                                                    onTap: () async {
                                                      ref
                                                          .read(
                                                              removalRequestNotifierProvider
                                                                  .notifier)
                                                          .approveRequests(
                                                              requests[index]
                                                                  .groupId,
                                                              requests[index]
                                                                  .userId);
                                                      // groupNotifier.removeGroup(widget.groupId);
                                                      // Get.back();
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: double.infinity,
                                            width: 50.w,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                Text(
                                                  'Pending',
                                                  style: Theme.of(context)
                                                      .primaryTextTheme
                                                      .titleSmall,
                                                ),
                                                SizedBox(height: 50.h),
                                                AppTextButton(
                                                  onPressed: () {},
                                                  title: 'Cancel',
                                                  lightColor: AppColors
                                                      .greyLight
                                                      .withValues(alpha: 0.3),
                                                  darkColor: AppColors.greyDark
                                                      .withValues(alpha: 0.3),
                                                )
                                              ],
                                            ),
                                          )
                                        ],
                                      ));
                                });
                          },
                          error: (err, st) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    size: 50.sp,
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary,
                                  ),
                                  SizedBox(height: 10.h),
                                  Text(
                                    "Error fetching removal requests: $err",
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleMedium,
                                  ),
                                ],
                              ),
                            );
                          })),
                ],
              )),
        ));
  }
}
