import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/enums/group_role.dart';
import 'package:productiv_mobile/features/group/group_settings.dart';
import 'package:productiv_mobile/features/home/task_screen/admin/task_screen.dart';
import 'package:productiv_mobile/features/home/views/widgets/members_list.dart';
import 'package:productiv_mobile/features/tasks/providers/auth_provider.dart';
import 'package:productiv_mobile/model/group_model.dart';
import 'package:productiv_mobile/provider/group_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/status_count_tile.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class GroupCard extends ConsumerStatefulWidget {
  final bool isPrivate;
  final String groupId;
  final List<dynamic>? admins;
  final List<dynamic>? members;
  final String groupName;
  final File? groupIcon;
  final String? groupIconUrl;
  final List<String>? membersImages;
  final String? groupCode;
  final String? dateJoined;
  final String? createdAt;
  final bool? preview;
  final String? description;
  final VoidCallback? onIconTapped;
  final bool? isMember;
  final int? membersCount;

  final Color color;
  final bool? isListView;

  const GroupCard({
    super.key,
    required this.isPrivate,
    required this.groupId,
    required this.groupName,
    this.description,
    this.membersImages,
    this.groupIconUrl,
    this.dateJoined,
    this.members,
    this.membersCount,
    this.createdAt,
    this.onIconTapped,
    this.isMember,
    required this.groupCode,
    this.admins,
    this.isListView,
    required this.color,
    this.groupIcon,
    this.preview = false,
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
  final bool _isTapped = false;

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
                    height: 340.h,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: dark
                              ? AppColors.greyDark.withValues(alpha: 0.2)
                              : AppColors.greyLight.withValues(alpha: 0.4),
                          blurRadius: 10.r,
                          spreadRadius: 2.r,
                          offset: Offset(0.w, 4.h),
                        )
                      ],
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
                                child: GestureDetector(
                                  onTap: () {
                                    _removeOverlay();
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    height: 55.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30.r),
                                      color: dark
                                          ? AppColors.greyDark.withValues(alpha: 0.1)
                                          : AppColors.greyLight
                                              .withValues(alpha: 0.1),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Ignore",
                                        style: Theme.of(context)
                                            .primaryTextTheme
                                            .titleLarge
                                            ?.copyWith(
                                              color: dark
                                                  ? AppColors.greyDark
                                                  : AppColors.greyLight,
                                              fontSize: 20,
                                              fontWeight: FontWeight.w400,
                                            ),
                                      ),
                                    ),
                                  ),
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
                                          .updateGroupName(widget.groupId,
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
          child: Container(
            width: 300.w,
            height: 150.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
              color:
                  dark ? AppColors.backgroundDark : AppColors.backgroundLight,
              boxShadow: [
                BoxShadow(
                  color: dark
                      ? AppColors.greyDark.withValues(alpha: 0.2)
                      : AppColors.greyLight.withValues(alpha: 0.4),
                  blurRadius: 10.r,
                  spreadRadius: 2.r,
                  offset: Offset(0.w, 4.h),
                )
              ],
            ),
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
                      child: GestureDetector(
                        onTap: () {
                          _removeOverlay();
                        },
                        child: Container(
                          width: double.infinity,
                          height: 55.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.r),
                            color: dark
                                ? AppColors.greyDark.withValues(alpha: 0.1)
                                : AppColors.greyLight.withValues(alpha: 0.1),
                          ),
                          child: Center(
                            child: Text(
                              "Cancel",
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: dark
                                        ? AppColors.greyDark
                                        : AppColors.greyLight,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 100.w,
                      height: 40.h,
                      child: ActionButton(
                        color: dark
                            ? AppColors.warmRed
                            : AppColors.warmRed.withValues(alpha: 0.7),
                        title: action2,
                        onTap: () => {
                          if (action2 == 'Delete')
                            {
                              ref
                                  .read(groupNotifierProvider.notifier)
                                  .removeGroup(widget.groupId),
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
        )
      ]),
    );
    Overlay.of(context, rootOverlay: true).insert(_leaveOverlayGroup!);
  }

  void _showColors(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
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
                  boxShadow: [
                    BoxShadow(
                      color: dark
                          ? AppColors.greyDark.withValues(alpha: 0.2)
                          : AppColors.greyLight.withValues(alpha: 0.4),
                      blurRadius: 10.r,
                      spreadRadius: 2.r,
                      offset: Offset(0.w, 4.h),
                    )
                  ],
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
                        children: List.generate(9, (index) {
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
                                      .updateGroupColor(widget.groupId, color);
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
    final uid = ref.read(authProvider.notifier).uid;
    final role = getUserRole(uid);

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
                                  if (role == GroupRole.admin) {
                                    _removeOverlay();
                                    _changeName(
                                        context, newNameController.text.trim());
                                  } else {
                                    AppSnackbar.show(context,
                                        'Only group admins can perform this action');
                                  }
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
                                          .withValues(alpha: 0.5)
                                      : AppColors.backgroundLight
                                          .withValues(alpha: 0.5),
                                  splashFactory: InkRipple.splashFactory,
                                  onTap: () {
                                    if (role == GroupRole.admin) {
                                      _showColors(
                                        context,
                                      );
                                    } else {
                                      AppSnackbar.show(context,
                                          'Only group admins can perform this action');
                                    }
                                  },
                                ),
                              ),
                            ),
                            IconButton(
                                onPressed: () {
                                  if (role == GroupRole.admin) {
                                    leaveGroup(
                                        context,
                                        'Are you sure you want to delete "${widget.groupName}"?',
                                        'Cancel',
                                        'Delete');
                                  } else {
                                    AppSnackbar.show(context,
                                        'Only group admins can perform this action');
                                  }
                                },
                                icon: Icon(LucideIcons.trash,
                                    color: dark
                                        ? AppColors.warmRed
                                        : AppColors.warmRed.withValues(alpha: 0.5))),
                            IconButton(
                                onPressed: () {
                                  _removeOverlay();
                                  Get.to(
                                      () => GroupSettingsPage(
                                          groupId: widget.groupId,
                                          membersCount: widget.membersCount,
                                          admins: widget.admins,
                                          members: widget.members,
                                          groupCode: widget.groupCode!,
                                          groupName: widget.groupName,
                                          groupColor: widget.color),
                                      transition: Transition.downToUp,
                                      duration:
                                          const Duration(milliseconds: 300));
                                  print("${widget.membersCount}");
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
    final uid = ref.read(authProvider.notifier).uid;
    final role = getUserRole(uid);

    return widget.preview!
        ? Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
              color: widget.color.withValues(alpha: 0.1),
              border: Border(
                left: BorderSide(
                  color: widget.color,
                  width: 5.w,
                ),
                right: BorderSide(
                  color: widget.color,
                  width: 1.w,
                ),
                top: BorderSide(
                  color: widget.color,
                  width: 1.w,
                ),
                bottom: BorderSide(
                  color: widget.color,
                  width: 1.w,
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                        onPressed: widget.onIconTapped!,
                        icon: Icon(
                          LucideIcons.x,
                          size: 20.sp,
                        )),
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: widget.color, width: 2.w)),
                        child: CircleAvatar(
                            radius: 30.r,
                            backgroundImage: widget.groupIcon != null
                                ? NetworkImage(widget.groupIconUrl!)
                                : const AssetImage(noUser) as ImageProvider),
                      ),
                      SizedBox(width: 10.w),
                      AutoSizeText(
                        minFontSize: 16,
                        maxLines: 1,
                        widget.groupName,
                        style: Theme.of(context)
                            .primaryTextTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    widget.description ?? "No description provided.",
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleMedium
                        ?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: dark
                                ? AppColors.backgroundLight.withValues(alpha: 0.7)
                                : AppColors.backgroundDark.withValues(alpha: 0.7)),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MembersList(
                        membersImages: widget.membersImages ?? [],
                        names: const [
                          'Alice Guith',
                          'Bob Openheimer',
                          'Charlie Kirk',
                          'David Okoeror',
                          'Eve Adelaja',
                          'Frank Lampard',
                        ],
                        maxVisible: 3,
                        isGrid: false,
                      ),
                      Text(
                        '${widget.membersCount} members',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .bodyMedium
                            ?.copyWith(
                                color: dark
                                    ? AppColors.greyDark.withValues(alpha: 0.7)
                                    : AppColors.greyLight.withValues(alpha: 0.7)),
                      )
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    width: double.infinity,
                    height: 40.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: dark
                          ? AppColors.greyDark.withValues(alpha: 0.1)
                          : AppColors.greyLight.withValues(alpha: 0.1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(LucideIcons.calendar,
                            size: 18.sp,
                            color: dark
                                ? AppColors.greyDark.withValues(alpha: 0.7)
                                : AppColors.greyLight.withValues(alpha: 0.7)),
                        SizedBox(width: 10.w),
                        Text('Created on ${widget.createdAt}',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.greyDark.withValues(alpha: 0.7)
                                        : AppColors.greyLight
                                            .withValues(alpha: 0.7))),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  ActionButton(
                    color: widget.isMember!
                        ? (dark
                            ? AppColors.greyDark.withValues(alpha: 0.3)
                            : AppColors.greyLight.withValues(alpha: 0.3))
                        : (dark ? AppColors.primaryDark : AppColors.primary),
                    title: widget.isMember! ? 'Already a member' : 'Join Group',
                    onTap: widget.isMember!
                        ? null
                        : () async {
                            await ref
                                .read(groupNotifierProvider.notifier)
                                .joinGroup(
                                    uid!,
                                    GroupModel(
                                        id: widget.groupId,
                                        createdAt:
                                            DateFormat("dd MMMM yyyy")
                                                .parse(widget.createdAt!),
                                        groupName: widget.groupName,
                                        groupDescription:
                                            widget.description ?? '',
                                        isPrivate: widget.isPrivate,
                                        membersCount: widget.membersCount ?? 0,
                                        groupCode: widget.groupCode!,
                                        color: widget.color,
                                        groupIconUrl: widget.groupIconUrl!,
                                        groupIconThumbUrl:
                                            widget.groupIconUrl!));

                            print("Join Group tapped");
                          },
                  )
                ],
              ),
            ),
          )
        : (widget.isListView!
            ? GestureDetector(
                onLongPress: () {
                  _showGroupOptions(context);
                },
                onTap: () {
                  Get.to(
                    () => TaskScreen(
                        groupCode: widget.groupCode,
                        groupId: widget.groupId,
                        groupName: widget.groupName,
                        groupIcon: widget.groupIcon,
                        membersCount: widget.membersCount ?? 0,
                        admins: widget.admins,
                        members: widget.members,
                        color: widget.color),
                    transition: Transition.fadeIn,
                    duration: const Duration(milliseconds: 400),
                  );
                },
                child: Container(
                    width: double.infinity,
                    height: 250.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: widget.color.withValues(alpha: 0.1),
                      border: Border(
                        left: BorderSide(
                          color: widget.color,
                          width: 5.w,
                        ),
                        right: BorderSide(
                          color: widget.color,
                          width: 1.w,
                        ),
                        top: BorderSide(
                          color: widget.color,
                          width: 1.w,
                        ),
                        bottom: BorderSide(
                          color: widget.color,
                          width: 1.w,
                        ),
                      ),
                    ),
                    child: AnimatedContainer(
                      transform: _isTapped
                          ? (Matrix4.identity()..scale(0.95))
                          : Matrix4.identity(),
                      duration: const Duration(milliseconds: 150),
                      child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 20.h),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 70.h,
                                width: double.infinity,
                                child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                                color: widget.color,
                                                width: 2.w)),
                                        child: CircleAvatar(
                                            radius: 30.r,
                                            backgroundImage: widget.groupIcon !=
                                                    null
                                                ? FileImage(widget.groupIcon!)
                                                : const AssetImage(noUser)
                                                    as ImageProvider),
                                      ),
                                      SizedBox(width: 10.w),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            AutoSizeText(
                                              minFontSize: 16,
                                              maxLines: 1,
                                              widget.groupName,
                                              style: Theme.of(context)
                                                  .primaryTextTheme
                                                  .titleLarge
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w500),
                                            ),
                                            Text(
                                              role == GroupRole.admin
                                                  ? "Admin"
                                                  : "Member",
                                              style: Theme.of(context)
                                                  .primaryTextTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: dark
                                                          ? AppColors
                                                              .backgroundLight
                                                              .withValues(alpha: 0.7)
                                                          : AppColors
                                                              .backgroundDark
                                                              .withValues(
                                                                  alpha: 0.7)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 20.w,
                                      ),
                                    ]),
                              ),
                              SizedBox(height: 10.h),
                              Expanded(
                                  child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  StatusCountTile(
                                      color: widget.color,
                                      status: 'Active',
                                      count: 0),
                                  StatusCountTile(
                                      color: dark
                                          ? AppColors.backgroundLight
                                          : AppColors.backgroundDark,
                                      status: 'Completed',
                                      count: 0),
                                  const StatusCountTile(
                                      color: AppColors.warmRed,
                                      status: 'Overdue',
                                      count: 0),
                                ],
                              )),
                              SizedBox(height: 10.h),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Updated about 7 hrs ago',
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withValues(alpha: 0.7)
                                              : AppColors.backgroundDark
                                                  .withValues(alpha: 0.7)),
                                ),
                              )
                            ],
                          )),
                    )),
              )
            : GestureDetector(
                onLongPress: () {
                  _showGroupOptions(context);
                },
                onTap: () {
                  print("Group ID: ${widget.groupId}");

                  Get.to(
                    () => TaskScreen(
                      groupName: widget.groupName,
                      groupIcon: widget.groupIcon,
                      membersCount: widget.membersCount!,
                      admins: widget.admins,
                      members: widget.members,
                      color: widget.color,
                      groupId: widget.groupId,
                    ),
                    transition: Transition.fadeIn,
                    duration: const Duration(milliseconds: 400),
                  );
                },
                child: Material(
                    borderRadius: BorderRadius.circular(30.r),
                    color: widget.color.withValues(alpha: 0.05),
                    child: Ink(
                        width: double.infinity,
                        height: 400.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                          color: widget.color.withValues(alpha: 0.1),
                          border: Border(
                            left: BorderSide(
                              color: widget.color,
                              width: 5.w,
                            ),
                            right: BorderSide(
                              color: widget.color,
                              width: 1.w,
                            ),
                            top: BorderSide(
                              color: widget.color,
                              width: 1.w,
                            ),
                            bottom: BorderSide(
                              color: widget.color,
                              width: 1.w,
                            ),
                          ),
                        ),
                        child: AnimatedContainer(
                          transform: _isTapped
                              ? (Matrix4.identity()..scale(0.95))
                              : Matrix4.identity(),
                          duration: const Duration(milliseconds: 150),
                          child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 3.h),
                              child: Column(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: widget.color, width: 2.w)),
                                    child: CircleAvatar(
                                        radius: 30.r,
                                        backgroundImage:
                                            widget.groupIcon != null
                                                ? FileImage(widget.groupIcon!)
                                                : const AssetImage(noUser)
                                                    as ImageProvider),
                                  ),
                                  AutoSizeText(
                                    minFontSize: 8,
                                    maxFontSize: 14,
                                    maxLines: 1,
                                    widget.groupName,
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleLarge
                                        ?.copyWith(fontWeight: FontWeight.w500),
                                  ),
                                  Text(
                                    role == GroupRole.admin
                                        ? "Admin"
                                        : "Member",
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleMedium
                                        ?.copyWith(
                                            fontWeight: FontWeight.w400,
                                            color: dark
                                                ? AppColors.backgroundLight
                                                    .withValues(alpha: 0.7)
                                                : AppColors.backgroundDark
                                                    .withValues(alpha: 0.7)),
                                  ),
                                  SizedBox(height: 5.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      StatusCountTile(
                                          width: 65.w,
                                          height: 65.w,
                                          color: widget.color,
                                          status: 'Active',
                                          count: 10),
                                      StatusCountTile(
                                          width: 65.w,
                                          height: 65.w,
                                          color: dark
                                              ? AppColors.backgroundLight
                                              : AppColors.backgroundDark,
                                          status: 'Completed',
                                          count: 10),
                                    ],
                                  ),
                                  SizedBox(height: 5.h),
                                  const StatusCountTile(
                                      width: double.infinity,
                                      color: AppColors.warmRed,
                                      status: 'Overdue',
                                      count: 10),
                                  SizedBox(height: 5.h),
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      'Updated 7 hrs ago',
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .bodySmall
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.backgroundLight
                                                      .withValues(alpha: 0.7)
                                                  : AppColors.backgroundDark
                                                      .withValues(alpha: 0.7)),
                                    ),
                                  )
                                ],
                              )),
                        ))),
              ));
  }
}
