import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/notification_container.dart';
import 'package:productiv_mobile/widget/textbutton.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
        body: SafeArea(
      child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
          child: DefaultTabController(
              length: 4,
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
                        "Notifications",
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
                      AppTextButton(
                        title: 'Mark all read',
                        onPressed: () {},
                      )
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                    width: double.infinity,
                    height: 50.h,
                    decoration: BoxDecoration(
                        color: dark
                            ? AppColors.greyDark.withValues(alpha: 0.1)
                            : AppColors.greyLight.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10.r)),
                    child: TabBar(
                        splashFactory: NoSplash.splashFactory,
                        dividerColor: Colors.transparent,
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 6.h),
                        indicatorWeight: 4.0,
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicator: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: dark
                                    ? AppColors.black.withValues(alpha: 0.3)
                                    : AppColors.greyLight.withValues(alpha: 0.3),
                                blurRadius: 10.r,
                                offset: Offset(0, 4.h),
                              ),
                            ],
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(10.r),
                            color: dark
                                ? AppColors.backgroundDark
                                : AppColors.backgroundLight),
                        tabs: [
                          Text(
                            'All',
                            style:
                                Theme.of(context).primaryTextTheme.titleMedium,
                          ),
                          Text(
                            'Pings',
                            style:
                                Theme.of(context).primaryTextTheme.titleMedium,
                          ),
                          Text(
                            'Tasks',
                            style:
                                Theme.of(context).primaryTextTheme.titleMedium,
                          ),
                          Text(
                            'Groups',
                            style:
                                Theme.of(context).primaryTextTheme.titleMedium,
                          ),
                        ]),
                  ),
                  SizedBox(height: 20.h),
                  Expanded(
                      child: TabBarView(children: [
                    allNotifications(context),
                    const Center(
                      child: Text('No Pings yet'),
                    ),
                    const Center(
                      child: Text('No Tasks yet'),
                    ),
                   allGroupsNotifications(context)
                  ]))
                ],
              ))),
    ));
  }
}

Widget allNotifications(BuildContext context) {
  return ListView(
    children: const [NotificationContainer()],
  );
}

Widget allPingsNotifications(BuildContext context) {
  return ListView(
    children: const [NotificationContainer()],
  );
}

Widget allTasksNotifications(BuildContext context) {
  return ListView(
    children: const [NotificationContainer()],
  );
}

Widget allGroupsNotifications(BuildContext context) {
  return ListView(
    children:  [
      const NotificationContainer(),
      SizedBox(height: 20.h),
      const NotificationContainer(),
      SizedBox(height: 20.h),
      const NotificationContainer(),
      SizedBox(height: 20.h),
      const NotificationContainer(),
      SizedBox(height: 20.h),
      const NotificationContainer(),
      SizedBox(height: 20.h),
      const NotificationContainer(),
      SizedBox(height: 20.h),
      const NotificationContainer(),
    ],
  );
}
