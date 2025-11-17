import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/group/group_settings.dart';
import 'package:productiv_mobile/features/home/task_screen/admin/admin_task_screen.dart';
import 'package:productiv_mobile/features/home/views/widgets/members_list.dart';
import 'package:productiv_mobile/provider/group_notifier.dart';
import 'package:productiv_mobile/provider/task_notifiier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class GroupCard extends ConsumerStatefulWidget {
  final bool isPrivate;
  final String? groupId;
  final bool isAdmin;
  final String groupName;
  final File? groupIcon;
  final List<String> membersImages;
  final String dateJoined;
  final String dateCreated;
  final Color color;
  const GroupCard({
    super.key,
    required this.isPrivate,
    this.groupId,
    required this.groupName,
    required this.membersImages,
    required this.dateJoined,
    required this.dateCreated,
    required this.isAdmin,
    required this.color,
    this.groupIcon,
  });

  @override
  ConsumerState<GroupCard> createState() => _GroupCardState();
}

class _GroupCardState extends ConsumerState<GroupCard> {
  OverlayEntry? _groupOptionsOverlay;
  OverlayEntry? _colorOverlay;
  OverlayEntry? _nameOverlay;
  Color? selectedColor;
  OverlayEntry? _leaveOverlayGroup;
  final newNameController = TextEditingController();

  void _changeName(BuildContext context, String newName) {
    final dark = HelperFunctions.isDarkMode(context);

    _nameOverlay = OverlayEntry(
        builder: (context) => Stack(
              children: [
                GestureDetector(
                    onTap: () {
                      _removeOverlay();
                    },
                    child: AnimatedOpacity(
                      opacity: 0.5,
                      duration: const Duration(seconds: 2),
                      child: Container(
                        color: Colors.black,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    )),
                Center(
                    // left: 50.w,
                    // top: 300.h,
                    child: Material(
                  borderRadius: BorderRadius.circular(30.r),
                  elevation: 8,
                  child: Container(
                    width: 300.w,
                    height: 400.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: dark
                          ? AppColors.backgroundDark
                          : AppColors.backgroundLight,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 18.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              'Edit Group Name',
                              style:
                                  Theme.of(context).primaryTextTheme.titleLarge,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text('Old Name',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium),
                          SizedBox(height: 10.h),
                          Container(
                            padding: EdgeInsets.only(
                                left: 30.w, top: 5.h, bottom: 3.h),
                            width: double.infinity,
                            height: 55.h,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: dark
                                        ? AppColors.greyDark
                                        : AppColors.greyLight),
                                borderRadius: BorderRadius.circular(30.r),
                                color: Colors.transparent),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12.w, vertical: 8.h),
                              child: Text(
                                widget.groupName,
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .titleMedium,
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Text('New Name',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            controller: newNameController,
                            hint: 'Enter new group name',
                          ),
                          SizedBox(
                            height: 30.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SizedBox(
                                width: 100.w,
                                height: 40.h,
                                child: ActionButton(
                                  color: dark
                                      ? AppColors.greyDark.withOpacity(0.4)
                                      : AppColors.greyLight.withOpacity(0.4),
                                  title: 'Ignore',
                                  onTap: () {
                                    _removeOverlay();
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 100.w,
                                height: 40.h,
                                child: ActionButton(
                                  title: 'Confirm',
                                  onTap: () {
                                    if (newNameController.text.isNotEmpty) {
                                      ref
                                          .read(groupNotifierProvider.notifier)
                                          .updateGroupName(widget.groupId!,
                                              newNameController.text.trim());
                                    } else {
                                      AppSnackbar.show(
                                          context, "Enter a new group name");
                                    }
                                    _removeOverlay();
                                  },
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ))
              ],
            ));
    Overlay.of(context, rootOverlay: true).insert(_nameOverlay!);
  }

  void leaveGroup(
      BuildContext context, String title, String action1, String action2) {
    final String groupName = widget.groupName;
    final dark = HelperFunctions.isDarkMode(context);

    _leaveOverlayGroup = OverlayEntry(
      builder: (context) => Stack(children: [
        GestureDetector(
          onTap: () {
            _removeOverlay();
          },
          child: AnimatedOpacity(
            opacity: 0.5,
            duration: const Duration(seconds: 2),
            child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black),
          ),
        ),
        Center(
          child: Material(
            borderRadius: BorderRadius.circular(20.r),
            color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
            child: Container(
              width: 300.w,
              height: 150.h,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(fontSize: 18.sp)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        width: 100.w,
                        height: 40.h,
                        child: ActionButton(
                          color: dark
                              ? AppColors.greyDark.withOpacity(0.3)
                              : AppColors.greyLight.withOpacity(0.3),
                          title: action1,
                          onTap: () {
                            _removeOverlay();
                            Get.back();
                          },
                        ),
                      ),
                      SizedBox(
                        width: 100.w,
                        height: 40.h,
                        child: ActionButton(
                          color: dark
                              ? AppColors.warmRed
                              : AppColors.warmRed.withOpacity(0.7),
                          title: action2,
                          onTap: () => {
                            if (action2 == 'Delete')
                              {
                                ref
                                    .read(groupNotifierProvider.notifier)
                                    .removeGroup(widget.groupId!),
                                AppSnackbar.show(
                                    context, "Group deleted successfully!"),
                                _removeOverlay(),
                              },
                          },
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        )
      ]),
    );
    Overlay.of(context, rootOverlay: true).insert(_leaveOverlayGroup!);
  }

  void _showColors(BuildContext context) {
    final TaskNotifier = ref.watch(taskNotifierProvider);

    final dark = HelperFunctions.isDarkMode(context);
    final List<Color> colors = [
      dark ? AppColors.dustyRoseDark : AppColors.dustyRoseLight,
      dark ? AppColors.oliveMistDark : AppColors.oliveMistLight,
      dark ? AppColors.dustyLavenderDark : AppColors.dustyLavenderLight,
      dark ? AppColors.warmSandDark : AppColors.warmSandLight,
      dark ? AppColors.mutedCoralDark : AppColors.mutedCoralLight,
      dark ? AppColors.softSageDark : AppColors.softSageLight,
      dark ? AppColors.hazyBlueDark : AppColors.hazyBlueLight,
      dark ? AppColors.fadedMauveDark : AppColors.fadedMauveLight,
      dark ? AppColors.powderMintDark : AppColors.powderMintLight,
      dark ? AppColors.palePeachDark : AppColors.palePeachLight,
      dark ? AppColors.cocoaMistDark : AppColors.cocoaMistLight,
      dark ? AppColors.mistyLilacDark : AppColors.mistyLilacLight,
      dark ? AppColors.duskyTealDark : AppColors.duskyTealLight,
      dark ? AppColors.smokyPlumDark : AppColors.smokyPlumLight,
      dark ? AppColors.dustBlueDark : AppColors.dustBlueLight,
      dark ? AppColors.paleButterDark : AppColors.paleButterLight,
      dark ? AppColors.frostedLeafDark : AppColors.frostedLeafLight,
      dark ? AppColors.creamClayDark : AppColors.creamClayLight,
    ];
    _colorOverlay = OverlayEntry(
      builder: (context) => Positioned(
        left: 40.w,
        top: 150.h,
        child: Material(
            color: Colors.transparent,
            child: Container(
                width: 300.w,
                height: 60.h,
                decoration: BoxDecoration(
                  color: dark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30.r),
                    child: ListView(
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        clipBehavior: Clip.hardEdge,
                        scrollDirection: Axis.horizontal,
                        children: List.generate(18, (index) {
                          final Color color = colors[index];
                          return Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedColor = color;
                                  });
                                  ref
                                      .read(groupNotifierProvider.notifier)
                                      .updateGroupColor(widget.groupId!, color);
                                },
                                child: Container(
                                  width: 30.w,
                                  height: 30.h,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: color,
                                      border: selectedColor == color
                                          ? Border.all(
                                              color: dark
                                                  ? AppColors.primaryDark
                                                  : AppColors.primary,
                                              width: 3.w)
                                          : null),
                                ),
                              ),
                              SizedBox(
                                width: 10.w,
                              )
                            ],
                          );
                        })),
                  ),
                ))),
      ),
    );
    Overlay.of(context, rootOverlay: true).insert(_colorOverlay!);
  }

  void _showGroupOptions(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    if (_groupOptionsOverlay != null) {
      return _removeOverlay();
    }
    _groupOptionsOverlay = OverlayEntry(
        builder: (context) => Stack(children: [
              GestureDetector(
                onTap: () {
                  _removeOverlay();
                },
                child: AnimatedOpacity(
                  opacity: 0.5,
                  duration: const Duration(seconds: 2),
                  child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      color: Colors.black),
                ),
              ),
              Positioned(
                  left: 40.w,
                  top: 80.h,
                  child: Material(
                    borderRadius: BorderRadius.circular(30.r),
                    color: Colors.transparent,
                    elevation: 8,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
                      width: 300.w,
                      height: 60.h,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                          color: dark
                              ? AppColors.backgroundDark
                              : AppColors.backgroundLight),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                                onPressed: () {
                                  _removeOverlay();
                                  _changeName(
                                      context, newNameController.text.trim());
                                },
                                icon: Icon(LucideIcons.pencilLine,
                                    color: dark
                                        ? AppColors.backgroundLight
                                        : AppColors.backgroundDark)),
                            Material(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(30.r),
                              child: Ink(
                                width: 30.w,
                                height: 30.h,
                                decoration: BoxDecoration(
                                  color: widget.color,
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(30.r),
                                  splashColor: dark
                                      ? AppColors.backgroundDark
                                          .withOpacity(0.5)
                                      : AppColors.backgroundLight
                                          .withOpacity(0.5),
                                  splashFactory: InkRipple.splashFactory,
                                  onTap: () {
                                    _showColors(context);
                                  },
                                ),
                              ),
                            ),
                            IconButton(
                                onPressed: () {
                                  leaveGroup(
                                      context,
                                      'Are you sure you want to leave "${widget.groupName}?',
                                      'Cancel',
                                      'Leave');
                                },
                                icon: Icon(Iconsax.logout,
                                    color: dark
                                        ? AppColors.warmRed
                                        : AppColors.warmRed.withOpacity(0.5))),
                            IconButton(
                                onPressed: () {
                                  leaveGroup(
                                      context,
                                      'Are you sure you want to delete "${widget.groupName}"?',
                                      'Cancel',
                                      'Delete');
                                },
                                icon: Icon(LucideIcons.trash,
                                    color: dark
                                        ? AppColors.warmRed
                                        : AppColors.warmRed.withOpacity(0.5))),
                            IconButton(
                                onPressed: () {
                                  _removeOverlay();
                                  Get.to(() => const GroupSettingsPage(),
                                      transition: Transition.downToUp,
                                      duration:
                                          const Duration(milliseconds: 300));
                                },
                                icon: Icon(Iconsax.more,
                                    color: dark
                                        ? AppColors.backgroundLight
                                        : AppColors.backgroundDark)),
                          ]),
                    ),
                  ))
            ]));
    Overlay.of(context, rootOverlay: true).insert(_groupOptionsOverlay!);
  }

  void _removeOverlay() {
    _groupOptionsOverlay?.remove();
    _groupOptionsOverlay = null;
    _colorOverlay?.remove();
    _colorOverlay = null;
    _leaveOverlayGroup?.remove();
    _leaveOverlayGroup = null;
    _nameOverlay?.remove();
    _nameOverlay = null;
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(30.r),
      color: widget.color,
      child: Stack(
        children: [
          Ink(
            width: double.infinity,
            height: 250.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: InkWell(
              onLongPress: () {
                _showGroupOptions(context);
              },
              borderRadius: BorderRadius.circular(30.r),
              splashColor: dark
                  ? AppColors.greyDark.withOpacity(0.3)
                  : AppColors.greyLight.withOpacity(0.3),
              splashFactory: InkSparkle.splashFactory,
              onTap: () {
                if (_groupOptionsOverlay != null || _colorOverlay != null) {
                  _removeOverlay();
                }
                Get.to(
                    () => AdminTaskScreen(
                        groupName: widget.groupName,
                        groupIcon: widget.groupIcon,
                        members: widget.membersImages.length,
                        color: widget.color),
                    transition: Transition.fadeIn,
                    duration: const Duration(milliseconds: 400));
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
                                widget.groupName,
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
                              backgroundImage: widget.groupIcon != null
                                  ? FileImage(widget.groupIcon!)
                                  : const AssetImage(noUser) as ImageProvider)
                        ]),
                    SizedBox(height: 10.h),
                    MembersList(
                        membersImages: widget.membersImages, maxVisible: 8),
                    SizedBox(height: 20.h),
                    widget.isAdmin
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
                              Text(widget.dateJoined,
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
                        Text(widget.dateCreated,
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
                widget.isAdmin ? Iconsax.medal_star5 : Iconsax.people5,
                size: 20.sp,
                color:
                    dark ? AppColors.backgroundLight : AppColors.backgroundDark,
              )),
          Positioned(
            bottom: 20.h,
            right: 20.w,
            child: Icon(
              widget.isPrivate ? Icons.lock : Iconsax.global,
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
