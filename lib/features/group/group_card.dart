import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/home/views/widgets/members_list.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class GroupCard extends StatelessWidget {
  final bool isPrivate;
  final bool isAdmin;
  final String groupName;
  final List<String> membersImages;
  final String dateJoined;
  final String dateCreated;
  const GroupCard({
    super.key,
    required this.isPrivate,
    required this.groupName,
    required this.membersImages,
    required this.dateJoined,
    required this.dateCreated,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(30.r),
      color: isPrivate
          ? dark
              ? AppColors.privateGroupDark
              : AppColors.privateGroupLight
          : dark
              ? AppColors.publicGroupDark
              : AppColors.publicGroupLight,
      child: Stack(
        children: [
          Ink(
            width: double.infinity,
            height: 250.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(30.r),
              splashColor: dark
                  ? AppColors.greyDark.withOpacity(0.3)
                  : AppColors.greyLight.withOpacity(0.3),
              splashFactory: InkSparkle.splashFactory,
              onTap: () {
                navController.updateIndex(2);
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 25.h),
                child: Column(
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
                                  ?.copyWith(fontSize: 24.sp),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        CircleAvatar(
                          radius: 15.r,
                          backgroundImage: const AssetImage(noUser),
                        )
                      ],
                    ),
                    SizedBox(height: 10.h),
                    MembersList(membersImages: membersImages, maxVisible: 8),
                    SizedBox(height: 20.h),
                    isAdmin
                        ? SizedBox(height: 2.h)
                        : Row(
                            children: [
                              Text('Date Joined : ',
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium
                                      ?.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withOpacity(0.7)
                                              : AppColors.backgroundDark
                                                  .withOpacity(0.7))),
                              Text(dateJoined,
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium
                                      ?.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withOpacity(0.7)
                                              : AppColors.backgroundDark
                                                  .withOpacity(0.7)))
                            ],
                          ),
                    Row(
                      children: [
                        Text('Date Created : ',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: dark
                                        ? AppColors.backgroundLight
                                            .withOpacity(0.7)
                                        : AppColors.backgroundDark
                                            .withOpacity(0.7))),
                        Text(dateCreated,
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: dark
                                        ? AppColors.backgroundLight
                                            .withOpacity(0.7)
                                        : AppColors.backgroundDark
                                            .withOpacity(0.7)))
                      ],
                    ),
                    SizedBox(height: 5.h),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
              bottom: 20.h,
              left: 20.w,
              child: Icon(
                isAdmin ? Iconsax.medal_star5 : Iconsax.people5,
                size: 20.sp,
                color:
                    dark ? AppColors.backgroundLight : AppColors.backgroundDark,
              )),
          Positioned(
            bottom: 20.h,
            right: 20.w,
            child: Icon(
              isPrivate ? Icons.lock : Iconsax.global,
              size: 15.sp,
              color:
                  dark ? AppColors.backgroundLight : AppColors.backgroundDark,
            ),
          )
        ],
      ),
    );
  }
}
