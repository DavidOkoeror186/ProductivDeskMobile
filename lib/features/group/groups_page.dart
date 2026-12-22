import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/group/admin_page.dart';
import 'package:productiv_mobile/features/group/member_space.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class GroupsPage extends StatefulWidget {
  const GroupsPage({super.key});

  @override
  State<GroupsPage> createState() => _GroupsPageState();
}

class _GroupsPageState extends State<GroupsPage> with TickerProviderStateMixin {
  bool isSearch = false;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
            child: Column(
              children: [
                isSearch
                    ? CustomTextField(
                      height: 40.h,
                        hint: "Search",
                        iconPresent: true,
                        iconPressed: () => setState(() {
                              isSearch = !isSearch;
                            }),
                        prefixIcon: const Icon(LucideIcons.arrowLeft))
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: 40.w),
                          Text(
                            "Groups",
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleLarge
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary),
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
                                    ? AppColors.greyDark.withValues(alpha: 0.5)
                                    : AppColors.greyLight.withValues(alpha: 0.5),
                                splashFactory: InkSparkle.splashFactory,
                                borderRadius: BorderRadius.circular(50.r),
                                onTap: () {
                                  setState(() {
                                    isSearch = !isSearch;
                                  });
                                },
                                child: Center(
                                  child: Icon(
                                    LucideIcons.search,
                                    size: 26.sp,
                                    color: dark
                                        ? AppColors.backgroundLight
                                        : AppColors.backgroundDark,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                SizedBox(height: 10.h),

                /// Tab Bar
                TabBar(
                  labelColor: dark ? AppColors.primaryDark : AppColors.primary,
                  unselectedLabelColor:
                      dark ? AppColors.greyDark : AppColors.greyLight,
                  dividerColor: Colors.transparent,
                  indicatorColor:
                      dark ? AppColors.primaryDark : AppColors.primary,
                  tabs: [
                    Tab(
                        icon:
                            Icon(LucideIcons.users, size: 26.sp)),
                    Tab(icon: Icon(LucideIcons.crown, size: 26.sp)),
                  ],
                ),
                const Expanded(
                  child: TabBarView(
                    children: [
                      MemberPage(),
                      AdminPage(),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
