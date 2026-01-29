import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:productiv_mobile/features/group/group_card.dart';
import 'package:productiv_mobile/features/tasks/providers/auth_provider.dart';
import 'package:productiv_mobile/provider/group_notifier.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class AdminPage extends ConsumerStatefulWidget {
  const AdminPage({super.key});

  @override
  ConsumerState<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends ConsumerState<AdminPage> {
  bool isListView = true;

  String _formatDate(DateTime date) {
    const months = [
      "",
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return "${date.day} ${months[date.month]} ${date.year}";
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(groupNotifierProvider.notifier).loadCreatedGroups(
          ref.read(authProvider.notifier).uid!);
    });
  }
  @override
  Widget build(BuildContext context) {
    final groupNotifier = ref.watch(groupNotifierProvider);
    final dark = HelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: SizedBox(
                height: 40.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Delete logic
                      },
                      child: Icon(
                        MdiIcons.trashCanOutline,
                        color: dark
                            ? AppColors.warmRed
                            : AppColors.warmRed.withOpacity(0.5),
                        size: 24.sp,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isListView = !isListView;
                        });
                      },
                      child: Icon(
                        isListView
                            ? MdiIcons.gridLarge
                            : MdiIcons.formatListBulleted,
                        color: dark
                            ? AppColors.backgroundLight
                            : AppColors.backgroundDark,
                        size: 24.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Main content area
            Expanded(
              child: groupNotifier.when(
                data: (groups) {
                  if (groups.isEmpty) {
                    return Center(
                      child: Text(
                        "No groups created yet",
                        style: Theme.of(context).primaryTextTheme.titleMedium,
                      ),
                    );
                  }
               

                  return isListView
                      ? ListView.builder(
                          padding: EdgeInsets.symmetric(
                              horizontal: 15.w, vertical: 12.h),
                          itemCount: groups.length,
                          itemBuilder: (context, index) {
                            final g = groups[index];
                            return Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: GroupCard(
                                groupCode:g.groupCode,
                                isListView: isListView,
                                groupId: g.id!,
                                groupIconUrl: g.groupIconUrl,
                                isPrivate: g.isPrivate,
                                groupName: g.groupName,
                                membersImages: const [noUser],
                                createdAt: _formatDate(g.createdAt!),
                                admins: g.admins,
                                dateJoined: '',
                                color: g.color,
                              ),
                            );
                          },
                        )
                      : GridView.builder(
                          padding: EdgeInsets.symmetric(
                              horizontal: 15.w, vertical: 12.h),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisSpacing: 10.w,
                            mainAxisSpacing: 10.h,
                            childAspectRatio: 0.55,
                            crossAxisCount: 2,
                          ),
                          itemCount: groups.length,
                          itemBuilder: (context, index) {
                            final g = groups[index];
                            return GroupCard(
                              isListView: isListView,
                              groupCode: g.groupCode,
                              groupId: g.id!,
                              groupIconUrl: g.groupIconUrl,
                              isPrivate: g.isPrivate,
                              groupName: g.groupName,
                              membersImages: const [noUser],
                              createdAt: _formatDate(g.createdAt!),
                              admins: g.admins,
                              dateJoined: '',
                              color: g.color,
                            );
                          });
                },
                error: (err, stack) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    throw Exception(err);
                  //   AppSnackbar.show(
                  //     context,
                  //     "$err",
                  //     undo: true,
                  //     title: "RETRY",
                  //     onPressed: () {
                  //       ref.invalidate(groupNotifierProvider);
                  //     },
                  //   );
                   }
                  );
                  return Center(
                    child: Container(
                      height: 250.h,
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 20.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.r),
                        color: dark
                            ? AppColors.backgroundDark
                            : AppColors.backgroundLight,
                      ),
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
                            "An error occurred, $err",
                            style:
                                Theme.of(context).primaryTextTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  );
                },
                loading: () => Center(
                  child: SizedBox(
                    height: 30.h,
                    width: 30.w,
                    child: CircularProgressIndicator(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
                      strokeWidth: 2.w,
                      color: dark ? AppColors.primaryDark : AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),

            // Add button
            Padding(
              padding: EdgeInsets.only(bottom: 20.h, top: 10.h),
              child: Material(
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
                      Get.toNamed(AppRouter.addGroup);
                    },
                    child: Center(
                      child: Icon(
                        MdiIcons.plus,
                        size: 26.sp,
                        color: dark
                            ? AppColors.backgroundLight
                            : AppColors.backgroundDark,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
