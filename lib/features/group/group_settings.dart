import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/customdropdown.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class GroupSettingsPage extends StatefulWidget {
  const GroupSettingsPage({super.key});

  @override
  State<GroupSettingsPage> createState() => _GroupSettingsPageState();
}

class _GroupSettingsPageState extends State<GroupSettingsPage> {
  @override
  bool isPrivate = true;
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    final List<String> joinSettings = [
      "Anyone can join",
      "Admin approval required",
      "Invite only"
    ];
    final dark = HelperFunctions.isDarkMode(context);
    final navController = Get.put(NavbarController());
    return Scaffold(
        body: SafeArea(
            child: Column(children: [
      Padding(
        padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Material(
            borderRadius: BorderRadius.circular(50.r),
            color: Colors.transparent,
            child: Ink(
              width: 30.w,
              height: 30.h,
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
                  navController.updateIndex(1);
                  Get.back();
                },
                child: Center(
                  child: Icon(
                    Icons.close,
                    color: dark
                        ? AppColors.backgroundLight
                        : AppColors.backgroundDark,
                  ),
                ),
              ),
            ),
          ),
          Text(
            'Group Settings',
            style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                  color: dark ? AppColors.primaryDark : AppColors.primary,
                ),
          ),
          Material(
            borderRadius: BorderRadius.circular(50.r),
            color: Colors.transparent,
            child: Ink(
              width: 30.w,
              height: 30.h,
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
                  navController.updateIndex(1);
                  Get.back();
                  AppSnackbar.show(
                      context, "Group settings saved successfully!");
                },
                child: Center(
                  child: Icon(
                    Icons.check,
                    color: dark
                        ? AppColors.backgroundLight
                        : AppColors.backgroundDark,
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
      Expanded(
        child: ListView(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
              width: double.infinity,
              height: 40.h,
              decoration: BoxDecoration(
                  color: dark
                      ? AppColors.greyDark.withOpacity(0.4)
                      : AppColors.greyLight.withOpacity(0.4)),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Basic Information',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 100.w, vertical: 20.h),
                          child: CircleAvatar(
                            backgroundColor: Colors.transparent,
                            radius: 70.r,
                            backgroundImage: const AssetImage(group),
                          ),
                        ),
                        Positioned(
                            top: 110.h,
                            right: 100.w,
                            child: Material(
                              borderRadius: BorderRadius.circular(50.r),
                              color: Colors.transparent,
                              child: Ink(
                                width: 40.w,
                                height: 40.h,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary),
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
                                      CupertinoIcons.pen,
                                      size: 26,
                                      color: dark
                                          ? AppColors.backgroundDark
                                          : AppColors.backgroundLight,
                                    ),
                                  ),
                                ),
                              ),
                            ))
                      ],
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      'Group Name',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary,
                            fontSize: 20,
                          ),
                    ),
                    SizedBox(height: 10.h),
                    CustomTextField(
                        height: 50.h,
                        borderRadius: BorderRadius.circular(20.r),
                        hint: 'Enter Group Name'),
                    SizedBox(height: 30.h),
                    //   Text(
                    //     'Group Description',
                    //     style: Theme.of(context)
                    //         .primaryTextTheme
                    //         .titleMedium
                    //         ?.copyWith(
                    //           color: dark
                    //               ? AppColors.primaryDark
                    //               : AppColors.primary,
                    //           fontSize: 20,
                    //         ),
                    //   ),
                    //   SizedBox(height: 10.h),
                    //   CustomTextField(
                    //       borderRadius: BorderRadius.circular(20.r),
                    //       hint: 'Enter task desctiption',
                    //       maxLines: 15,
                    //       height: 200.h),
                    // ])),
                    SizedBox(height: 20.h),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                      width: double.infinity,
                      height: 40.h,
                      decoration: BoxDecoration(
                          color: dark
                              ? AppColors.greyDark.withOpacity(0.4)
                              : AppColors.greyLight.withOpacity(0.4)),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Privacy and Join Settings',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: 20.h, horizontal: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Material(
                                        borderRadius:
                                            BorderRadius.circular(5.r),
                                        color: Colors.transparent,
                                        child: Ink(
                                          width: 20.w,
                                          height: 20.h,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: dark
                                                    ? AppColors.primaryDark
                                                    : AppColors.primary),
                                            borderRadius:
                                                BorderRadius.circular(5.r),
                                          ),
                                          child: InkWell(
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                              splashColor: dark
                                                  ? AppColors.greyDark
                                                      .withOpacity(0.3)
                                                  : AppColors.greyLight
                                                      .withOpacity(0.3),
                                              splashFactory:
                                                  InkSparkle.splashFactory,
                                              onTap: () {
                                                setState(() {
                                                  isPrivate = true;
                                                });
                                              },
                                              child: isPrivate
                                                  ? Container(
                                                      width: 20.w,
                                                      height: 20.h,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5.r),
                                                        color: dark
                                                            ? AppColors
                                                                .primaryDark
                                                            : AppColors.primary,
                                                      ),
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.check,
                                                          size: 18.sp,
                                                          color: dark
                                                              ? AppColors
                                                                  .backgroundDark
                                                              : AppColors
                                                                  .backgroundLight,
                                                        ),
                                                      ))
                                                  : Container(
                                                      width: 20.w,
                                                      height: 20.h,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5.r),
                                                        color:
                                                            Colors.transparent,
                                                      ),
                                                    )),
                                        )),
                                    SizedBox(width: 30.w),
                                    Text(
                                      "Private",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.backgroundLight
                                                  : AppColors.backgroundDark),
                                      textAlign: TextAlign.center,
                                    ),
                                  ]),
                              SizedBox(height: 20.h),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Material(
                                        borderRadius:
                                            BorderRadius.circular(5.r),
                                        color: Colors.transparent,
                                        child: Ink(
                                          width: 20.w,
                                          height: 20.h,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: dark
                                                    ? AppColors.primaryDark
                                                    : AppColors.primary),
                                            borderRadius:
                                                BorderRadius.circular(5.r),
                                          ),
                                          child: InkWell(
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                              splashColor: dark
                                                  ? AppColors.greyDark
                                                      .withOpacity(0.3)
                                                  : AppColors.greyLight
                                                      .withOpacity(0.3),
                                              splashFactory:
                                                  InkSparkle.splashFactory,
                                              onTap: () {
                                                setState(() {
                                                  isPrivate = false;
                                                });
                                              },
                                              child: isPrivate
                                                  ? Container(
                                                      width: 20.w,
                                                      height: 20.h,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5.r),
                                                        color:
                                                            Colors.transparent,
                                                      ),
                                                    )
                                                  : Container(
                                                      width: 20.w,
                                                      height: 20.h,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5.r),
                                                        color: dark
                                                            ? AppColors
                                                                .primaryDark
                                                            : AppColors.primary,
                                                      ),
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.check,
                                                          size: 18.sp,
                                                          color: dark
                                                              ? AppColors
                                                                  .backgroundDark
                                                              : AppColors
                                                                  .backgroundLight,
                                                        ),
                                                      ))),
                                        )),
                                    SizedBox(width: 30.w),
                                    Text(
                                      "Public",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.backgroundLight
                                                  : AppColors.backgroundDark),
                                      textAlign: TextAlign.center,
                                    ),
                                  ]),
                            ],
                          ),
                          SizedBox(height: 30.h),
                          CustomDropdown(
                              width: double.infinity, items: joinSettings),
                        ],
                      ),
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                      width: double.infinity,
                      height: 40.h,
                      decoration: BoxDecoration(
                          color: dark
                              ? AppColors.greyDark.withOpacity(0.4)
                              : AppColors.greyLight.withOpacity(0.4)),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Notification',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: 20.h, horizontal: 20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Mute Group Notifications',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(
                                      color: dark
                                          ? AppColors.backgroundLight
                                          : AppColors.backgroundDark),
                              textAlign: TextAlign.center,
                            ),
                            GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isSelected = !isSelected;
                                  });
                                },
                                child: isSelected
                                    ? Icon(
                                        LucideIcons.bell,
                                        color: dark
                                            ? AppColors.primaryDark
                                            : AppColors.primary,
                                      )
                                    : Icon(LucideIcons.bellOff,
                                        color: dark
                                            ? AppColors.primaryDark
                                            : AppColors.primary)),
                          ],
                        )),

                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                      width: double.infinity,
                      height: 40.h,
                      decoration: BoxDecoration(
                          color: dark
                              ? AppColors.greyDark.withOpacity(0.4)
                              : AppColors.greyLight.withOpacity(0.4)),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Danger Zone',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 20.h),
                      child: Column(
                        children: [
                          Material(
                            borderRadius: BorderRadius.circular(20.r),
                            color: Colors.transparent,
                            child: Ink(
                              width: double.infinity,
                              height: 50.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.r)),
                              child: InkWell(
                                splashColor: dark
                                    ? AppColors.greyDark.withOpacity(0.5)
                                    : AppColors.greyLight.withOpacity(0.5),
                                splashFactory: InkRipple.splashFactory,
                                borderRadius: BorderRadius.circular(20.r),
                                onTap: () {},
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Icon(Iconsax.logout,
                                        color: dark
                                            ? AppColors.warmRed
                                            : AppColors.warmRed
                                                .withOpacity(0.4)),
                                    SizedBox(width: 20.w),
                                    Text(
                                      'Leave group',
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.warmRed
                                                  : AppColors.warmRed
                                                      .withOpacity(0.4),
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Material(
                            borderRadius: BorderRadius.circular(20.r),
                            color: Colors.transparent,
                            child: Ink(
                              width: double.infinity,
                              height: 50.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.r)),
                              child: InkWell(
                                splashColor: dark
                                    ? AppColors.greyDark.withOpacity(0.5)
                                    : AppColors.greyLight.withOpacity(0.5),
                                splashFactory: InkRipple.splashFactory,
                                borderRadius: BorderRadius.circular(20.r),
                                onTap: () {},
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Icon(Iconsax.trash,
                                        color: dark
                                            ? AppColors.warmRed
                                            : AppColors.warmRed
                                                .withOpacity(0.4)),
                                    SizedBox(width: 20.w),
                                    Text(
                                      'Delete group',
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.warmRed
                                                  : AppColors.warmRed
                                                      .withOpacity(0.4),
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ))
          ],
        ),
      ),
    ])));
  }
}
