// ignore_for_file: unrelated_type_equality_checks

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/enums/group_role.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/group/removal_request.dart';
import 'package:productiv_mobile/features/group/view_members.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/group_repository.dart';
import 'package:productiv_mobile/features/tasks/providers/auth_provider.dart';
import 'package:productiv_mobile/model/removal_request_model.dart';
import 'package:productiv_mobile/provider/removal_request_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textbutton.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class GroupSettingsPage extends ConsumerStatefulWidget {
  final String groupName;
  final Color groupColor;
  final String groupCode;
  final List<dynamic>? admins;
  final List<dynamic>? members;
  final String groupId;
  final int? membersCount;
  final String? groupDescription;
  const GroupSettingsPage(
      {super.key,
      required this.groupName,
      required this.groupCode,
      required this.groupId,
      this.members,
      this.membersCount,
      this.groupDescription,
      this.admins,
      required this.groupColor});

  @override
  ConsumerState<GroupSettingsPage> createState() => _GroupSettingsPageState();
}

class _GroupSettingsPageState extends ConsumerState<GroupSettingsPage> {
  OverlayEntry? _deleteOverlay;
  final ImagePicker _picker = ImagePicker();
  File? selectedImage;
  bool requestSent = false;
  final GroupRepository _repository = GroupRepository();

  GroupRole getUserRole(String? uid) {
    if (uid == null) return GroupRole.guest;
    final admins = widget.admins ?? const <String>[];
    final members = widget.members ?? const <String>[];
    if (admins.contains(uid)) {
      return GroupRole.admin;
    }
    if (members.contains(uid)) {
      return GroupRole.member;
    }
    return GroupRole.guest;
  }

  void copyGroupID(String groupId) {
    Clipboard.setData(ClipboardData(text: groupId));
  }

  Future<void> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1800,
        maxHeight: 1800,
        imageQuality: 85);

    if (image != null) {
      final File file = File(image.path);
      if (await file.exists()) {
        setState(() {
          selectedImage = file;
          AppSnackbar.show(context, "Image selected");
        });
      } else {
        AppSnackbar.show(context, "File does not exist!");
      }
    }
  }

  Future<void> pickImageFromCamera() async {
    final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1800,
        maxHeight: 1800,
        imageQuality: 85);

    if (image != null) {
      final File file = File(image.path);
      if (await file.exists()) {
        setState(() {
          selectedImage = file;
          AppSnackbar.show(context, "Image selected");
        });
      } else {
        AppSnackbar.show(context, "File does not exist!");
      }
    }
  }

  void _deleteGroup(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    _deleteOverlay = OverlayEntry(builder: (context) {
      return Stack(
        children: [
          GestureDetector(
            onTap: () {},
            child: AnimatedOpacity(
              opacity: 0.5,
              duration: const Duration(seconds: 2),
              child: Container(
                color: Colors.black,
                width: double.infinity,
                height: double.infinity,
              ),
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
                  Text("Are you sure you want to leave ${widget.groupName}",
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
                          title: "Leave",
                          onTap: () => _removeOverlay(),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      );
    });
    Overlay.of(context, rootOverlay: true).insert(_deleteOverlay!);
  }

  void _removeOverlay() {
    _deleteOverlay?.remove();
    _deleteOverlay = null;
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    final navController = Get.put(NavbarController());
    final TextEditingController groupNameController =
        TextEditingController(text: widget.groupName);
    final TextEditingController groupDescriptionController =
        TextEditingController(text: widget.groupDescription ?? '');
    final uid = ref.read(authProvider.notifier).uid!;
    final role = getUserRole(uid);
    final removalRequestNotifier = ref.watch(removalRequestNotifierProvider);
    // bool requestSent = false;

    return FutureBuilder<bool>(
      future: _repository.hasPendingRemovalRequests(widget.groupId),
      builder: (context, snapshot) {
        final hasPendingRequests = snapshot.data ?? false;

        return Scaffold(
            body: SafeArea(
                child: Column(children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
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
                            ? AppColors.greyDark.withValues(alpha: 0.5)
                            : AppColors.greyLight.withValues(alpha: 0.5),
                        splashFactory: InkSparkle.splashFactory,
                        borderRadius: BorderRadius.circular(50.r),
                        onTap: () {
                          navController.updateIndex(1);
                          Get.back();
                        },
                        child: Center(
                          child: Icon(
                            role == GroupRole.admin
                                ? Icons.close
                                : Icons.arrow_back,
                            color: dark
                                ? AppColors.backgroundLight
                                : AppColors.backgroundDark,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    role == GroupRole.admin ? 'Group Settings' : "Group Info",
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleLarge
                        ?.copyWith(color: widget.groupColor),
                  ),
                  role == GroupRole.admin
                      ? Material(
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
                                  ? AppColors.greyDark.withValues(alpha: 0.5)
                                  : AppColors.greyLight.withValues(alpha: 0.5),
                              splashFactory: InkSparkle.splashFactory,
                              borderRadius: BorderRadius.circular(50.r),
                              onTap: () {
                                navController.updateIndex(1);
                                Get.back();
                                AppSnackbar.show(context,
                                    "Group settings saved successfully!");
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
                        )
                      : SizedBox(width: 30.w)
                ]),
          ),
          Expanded(
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: SingleChildScrollView(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        role == GroupRole.admin
                            ? Stack(children: [
                                SizedBox(
                                  width: double.infinity,
                                  height: 70.h,
                                ),
                                Align(
                                    alignment: Alignment.center,
                                    child: selectedImage != null
                                        ? Container(
                                            width: 100.w,
                                            height: 100.h,
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image: FileImage(
                                                      selectedImage!)),
                                              shape: BoxShape.circle,
                                            ),
                                          )
                                        : Container(
                                            width: 100.w,
                                            height: 100.h,
                                            decoration: BoxDecoration(
                                              color: widget.groupColor
                                                  .withValues(alpha: 0.2),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Center(
                                              child: Text(
                                                getInitials(widget.groupName),
                                                style: Theme.of(context)
                                                    .primaryTextTheme
                                                    .displaySmall
                                                    ?.copyWith(
                                                        color:
                                                            widget.groupColor),
                                              ),
                                            ),
                                          )),
                                Positioned(
                                    bottom: 0.h,
                                    right: 125.w,
                                    child: GestureDetector(
                                      onTap: () {
                                        showModalBottomSheet(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return SizedBox(
                                                height: 250.h,
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 20.w,
                                                      vertical: 8.h),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                          "Choose an image source",
                                                          style: Theme.of(
                                                                  context)
                                                              .primaryTextTheme
                                                              .titleLarge),
                                                      SizedBox(height: 30.h),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceEvenly,
                                                        children: [
                                                          Material(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        30.r),
                                                            color: Colors
                                                                .transparent,
                                                            child: Ink(
                                                              width: 100.w,
                                                              height: 100.w,
                                                              decoration: BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                          30.r),
                                                                  border: Border.all(
                                                                      width:
                                                                          0.5.w,
                                                                      color: dark
                                                                          ? AppColors.backgroundLight.withValues(
                                                                              alpha: 0.5)
                                                                          : AppColors
                                                                              .backgroundDark
                                                                              .withValues(alpha: 0.5))),
                                                              child: InkWell(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            30.r),
                                                                splashFactory:
                                                                    InkRipple
                                                                        .splashFactory,
                                                                onTap: () =>
                                                                    pickImageFromCamera(),
                                                                child: Center(
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal: 20
                                                                            .w,
                                                                        vertical:
                                                                            12.h),
                                                                    child:
                                                                        Column(
                                                                      children: [
                                                                        Icon(
                                                                          LucideIcons
                                                                              .camera,
                                                                          color: dark
                                                                              ? AppColors.backgroundLight
                                                                              : AppColors.backgroundDark,
                                                                        ),
                                                                        SizedBox(
                                                                          height:
                                                                              20.h,
                                                                        ),
                                                                        Text(
                                                                          "Camera",
                                                                          style: Theme.of(context)
                                                                              .primaryTextTheme
                                                                              .titleMedium,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              height: 20.h),
                                                          Material(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        30.r),
                                                            color: Colors
                                                                .transparent,
                                                            child: Ink(
                                                              width: 100.w,
                                                              height: 100.w,
                                                              decoration: BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                          30.r),
                                                                  border: Border.all(
                                                                      width:
                                                                          0.5.w,
                                                                      color: dark
                                                                          ? AppColors.backgroundLight.withValues(
                                                                              alpha: 0.5)
                                                                          : AppColors
                                                                              .backgroundDark
                                                                              .withValues(alpha: 0.5))),
                                                              child: InkWell(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            30.r),
                                                                splashFactory:
                                                                    InkRipple
                                                                        .splashFactory,
                                                                onTap: () =>
                                                                    pickImageFromGallery(),
                                                                child: Center(
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal: 20
                                                                            .w,
                                                                        vertical:
                                                                            12.h),
                                                                    child:
                                                                        Column(
                                                                      children: [
                                                                        Icon(
                                                                          LucideIcons
                                                                              .image,
                                                                          color: dark
                                                                              ? AppColors.backgroundLight
                                                                              : AppColors.backgroundDark,
                                                                        ),
                                                                        SizedBox(
                                                                          height:
                                                                              20.h,
                                                                        ),
                                                                        Text(
                                                                          "Gallery",
                                                                          style: Theme.of(context)
                                                                              .primaryTextTheme
                                                                              .titleMedium,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              );
                                            });
                                      },
                                      child: Container(
                                        width: 40.w,
                                        height: 40.h,
                                        decoration: BoxDecoration(
                                            color: widget.groupColor
                                                .withValues(alpha: 0.4),
                                            shape: BoxShape.circle),
                                        child: Center(
                                          child: Icon(
                                            LucideIcons.camera,
                                            color: dark
                                                ? AppColors.backgroundLight
                                                : AppColors.backgroundDark,
                                          ),
                                        ),
                                      ),
                                    ))
                              ])
                            : Align(
                                alignment: Alignment.center,
                                child: selectedImage != null
                                    ? Container(
                                        width: 100.w,
                                        height: 100.h,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: FileImage(selectedImage!)),
                                          shape: BoxShape.circle,
                                        ),
                                      )
                                    : Container(
                                        width: 100.w,
                                        height: 100.h,
                                        decoration: BoxDecoration(
                                          color: widget.groupColor
                                              .withValues(alpha: 0.2),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            getInitials(widget.groupName),
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .displaySmall
                                                ?.copyWith(
                                                    color: widget.groupColor),
                                          ),
                                        ),
                                      )),
                        role == GroupRole.admin
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Group Name',
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(color: widget.groupColor)),
                                  SizedBox(height: 10.h),
                                  CustomTextField(
                                      hint: 'Enter Group Name',
                                      controller: groupNameController),
                                  SizedBox(height: 30.h),
                                  Text('Group Description',
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium
                                          ?.copyWith(color: widget.groupColor)),
                                  SizedBox(height: 10.h),
                                  CustomTextField(
                                      hint: 'Enter Group Description',
                                      controller: groupDescriptionController,
                                      maxLines: 3),
                                  SizedBox(height: 30.h),
                                ],
                              )
                            : SizedBox(height: 30.h),
                        Column(
                          children: [
                            Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 10.h, horizontal: 20.w),
                                width: double.infinity,
                                height: 50.h,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: dark
                                            ? AppColors.backgroundLight
                                                .withValues(alpha: 0.3)
                                            : AppColors.backgroundDark
                                                .withValues(alpha: 0.3)),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30.r),
                                      topRight: Radius.circular(30.r),
                                    )),
                                child: Text(
                                  'Group Information',
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium
                                      ?.copyWith(color: widget.groupColor),
                                )),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 20.h, horizontal: 5.w),
                              width: double.infinity,
                              height: 280.h,
                              decoration: BoxDecoration(
                                  border: Border(
                                      left: BorderSide(
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withValues(alpha: 0.3)
                                              : AppColors.backgroundDark
                                                  .withValues(alpha: 0.3)),
                                      right: BorderSide(
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withValues(alpha: 0.3)
                                              : AppColors.backgroundDark
                                                  .withValues(alpha: 0.3)),
                                      bottom: BorderSide(
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withValues(alpha: 0.3)
                                              : AppColors.backgroundDark
                                                  .withValues(alpha: 0.3))),
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(30.r),
                                    bottomRight: Radius.circular(30.r),
                                  )),
                              child: Column(
                                children: [
                                  ListTile(
                                    leading: Container(
                                      width: 60.h,
                                      height: 60.h,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20.r),
                                          color: dark
                                              ? AppColors.taskBlueDark
                                                  .withValues(alpha: 0.1)
                                              : AppColors.taskBlueLight
                                                  .withValues(alpha: 0.1)),
                                      child: Center(
                                        child: Icon(LucideIcons.shield,
                                            size: 28.sp,
                                            color: dark
                                                ? AppColors.taskBlueDark
                                                : AppColors.taskBlueLight),
                                      ),
                                    ),
                                    title: Text(
                                      "Your Role",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium,
                                    ),
                                    subtitle: Text(
                                      'Your permissions',
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleSmall
                                          ?.copyWith(
                                              fontWeight: FontWeight.w300),
                                    ),
                                    trailing: Container(
                                      width: 100.h,
                                      height: 40.h,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20.r),
                                          color: dark
                                              ? AppColors.taskBlueDark
                                                  .withValues(alpha: 0.1)
                                              : AppColors.taskBlueLight
                                                  .withValues(alpha: 0.1)),
                                      child: Center(
                                        child: Text(
                                            role == GroupRole.admin
                                                ? 'Admin'
                                                : "Member",
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    color: dark
                                                        ? AppColors.taskBlueDark
                                                        : AppColors
                                                            .taskBlueLight)),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 5.h),
                                  Container(
                                    width: double.infinity,
                                    height: 1.h,
                                    color: dark
                                        ? AppColors.backgroundLight
                                            .withValues(alpha: 0.3)
                                        : AppColors.backgroundDark
                                            .withValues(alpha: 0.3),
                                  ),
                                  SizedBox(height: 5.h),
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(() => const ViewMembers(),
                                          transition: Transition.fadeIn,
                                          duration: const Duration(seconds: 1));
                                    },
                                    child: ListTile(
                                      leading: Container(
                                        width: 60.h,
                                        height: 60.h,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(20.r),
                                            color: dark
                                                ? AppColors.taskPurpleDark
                                                    .withValues(alpha: 0.1)
                                                : AppColors.taskPurpleLight
                                                    .withValues(alpha: 0.1)),
                                        child: Center(
                                          child: Icon(
                                              LucideIcons.users,
                                              size: 28.sp,
                                              color: dark
                                                  ? AppColors.taskPurpleDark
                                                  : AppColors.taskPurpleLight),
                                        ),
                                      ),
                                      title: Text(
                                        "Members",
                                        style: Theme.of(context)
                                            .primaryTextTheme
                                            .titleMedium,
                                      ),
                                      subtitle: Text(
                                        'Total group members',
                                        style: Theme.of(context)
                                            .primaryTextTheme
                                            .titleSmall
                                            ?.copyWith(
                                                fontWeight: FontWeight.w300),
                                      ),
                                      trailing: Text(
                                          widget.membersCount.toString(),
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .titleLarge),
                                    ),
                                  ),
                                  SizedBox(height: 5.h),
                                  Container(
                                    width: double.infinity,
                                    height: 1.h,
                                    color: dark
                                        ? AppColors.backgroundLight
                                            .withValues(alpha: 0.3)
                                        : AppColors.backgroundDark
                                            .withValues(alpha: 0.3),
                                  ),
                                  SizedBox(height: 5.h),
                                  ListTile(
                                    leading: Container(
                                      width: 60.h,
                                      height: 60.h,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20.r),
                                          color: dark
                                              ? AppColors.taskGreenDark
                                                  .withValues(alpha: 0.1)
                                              : AppColors.taskGreenLight
                                                  .withValues(alpha: 0.1)),
                                      child: Center(
                                        child: Icon(LucideIcons.copy,
                                            size: 28.sp,
                                            color: dark
                                                ? AppColors.taskGreenDark
                                                : AppColors.taskGreenLight),
                                      ),
                                    ),
                                    title: Text(
                                      "Group ID",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium,
                                    ),
                                    subtitle: Text(
                                      widget.groupCode,
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleSmall
                                          ?.copyWith(
                                              fontWeight: FontWeight.w300),
                                    ),
                                    trailing: Container(
                                      width: 40.h,
                                      height: 40.h,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10.r),
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withValues(alpha: 0.1)
                                              : AppColors.backgroundDark
                                                  .withValues(alpha: 0.1)),
                                      child: Center(
                                          child: IconButton(
                                        onPressed: () {
                                          copyGroupID(widget.groupCode);
                                        },
                                        icon: Icon(LucideIcons.copy,
                                            size: 18.sp,
                                            color: dark
                                                ? AppColors.backgroundLight
                                                : AppColors.backgroundDark),
                                      )),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30.h),
                        Column(
                          children: [
                            Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 10.h, horizontal: 20.w),
                                width: double.infinity,
                                height: 50.h,
                                decoration: BoxDecoration(
                                    color: dark
                                        ? AppColors.taskRedDark.withValues(alpha: 0.1)
                                        : AppColors.taskRedLight
                                            .withValues(alpha: 0.1),
                                    border: Border.all(
                                        color: dark
                                            ? AppColors.backgroundLight
                                                .withValues(alpha: 0.3)
                                            : AppColors.backgroundDark
                                                .withValues(alpha: 0.3)),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30.r),
                                      topRight: Radius.circular(30.r),
                                    )),
                                child: Text(
                                  'Danger Zone',
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium
                                      ?.copyWith(
                                          color: dark
                                              ? AppColors.taskRedDark
                                              : AppColors.taskRedLight),
                                )),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 20.h, horizontal: 5.w),
                              width: double.infinity,
                              height:
                                  role == GroupRole.admin && hasPendingRequests
                                      ? 190.h
                                      : 112.h,
                              decoration: BoxDecoration(
                                  border: Border(
                                      left: BorderSide(
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withValues(alpha: 0.3)
                                              : AppColors.backgroundDark
                                                  .withValues(alpha: 0.3)),
                                      right: BorderSide(
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withValues(alpha: 0.3)
                                              : AppColors.backgroundDark
                                                  .withValues(alpha: 0.3)),
                                      bottom: BorderSide(
                                          color: dark
                                              ? AppColors.backgroundLight
                                                  .withValues(alpha: 0.3)
                                              : AppColors.backgroundDark
                                                  .withValues(alpha: 0.3))),
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(30.r),
                                    bottomRight: Radius.circular(30.r),
                                  )),
                              child: Column(
                                children: [
                                  role == GroupRole.admin && hasPendingRequests
                                      ? Column(
                                          children: [
                                            GestureDetector(
                                                onTap: () async {
                                                      final List<String>
                                                        requesterIds =
                                                        await _repository
                                                            .fetchRequesterIds(
                                                                widget.groupId);
                                                    Get.to(
                                                      () => RemovalRequestsPage(
                                                        groupId: widget.groupId,
                                                        uid: requesterIds,
                                                      ),
                                                    );
                                                    print(
                                                        "Requester IDs : ${requesterIds.length}");
                                                },
                                                child: ListTile(
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                          horizontal: 20.w),
                                                  leading: Container(
                                                    width: 60.h,
                                                    height: 60.h,
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20.r),
                                                        color: dark
                                                            ? AppColors
                                                                .taskRedDark
                                                                .withValues(
                                                                    alpha: 0.1)
                                                            : AppColors
                                                                .taskRedLight
                                                                .withValues(
                                                                    alpha: 0.1)),
                                                    child: Center(
                                                      child: Icon(
                                                          LucideIcons
                                                              .userMinus,
                                                          size: 28.sp,
                                                          color: dark
                                                              ? AppColors
                                                                  .taskRedDark
                                                              : AppColors
                                                                  .taskRedLight),
                                                    ),
                                                  ),
                                                  title: Text(
                                                    "Removal Request",
                                                    style: Theme.of(context)
                                                        .primaryTextTheme
                                                        .titleMedium,
                                                  ),
                                                  subtitle: Text(
                                                    "A member has requested to be removed from this group",
                                                    style: Theme.of(context)
                                                        .primaryTextTheme
                                                        .titleSmall
                                                        ?.copyWith(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w300),
                                                  ),
                                                )),
                                            SizedBox(height: 5.h),
                                            Container(
                                              width: double.infinity,
                                              height: 1.h,
                                              color: dark
                                                  ? AppColors.backgroundLight
                                                      .withValues(alpha: 0.3)
                                                  : AppColors.backgroundDark
                                                      .withValues(alpha: 0.3),
                                            ),
                                            SizedBox(height: 5.h),
                                          ],
                                        )
                                      :const SizedBox(),
                                  GestureDetector(
                                    onTap: () {
                                      if (role == GroupRole.admin) {
                                        _deleteGroup(context);
                                      } else if (!requestSent) {
                                        setState(() {
                                          requestSent = true;
                                        });
                                        ref
                                            .read(removalRequestNotifierProvider
                                                .notifier)
                                            .addRequest(RemovalRequestModel(
                                                userId: uid,
                                                status: 'pending',
                                                groupId: widget.groupId,
                                                requestedAt: DateTime.now()));
                                      }
                                    },
                                    child: ListTile(
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 20.w),
                                      leading: Container(
                                        width: 60.h,
                                        height: 60.h,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(20.r),
                                            color: dark
                                                ? AppColors.taskRedDark
                                                    .withValues(alpha: 0.1)
                                                : AppColors.taskRedLight
                                                    .withValues(alpha: 0.1)),
                                        child: Center(
                                          child: Icon(
                                              role == GroupRole.admin
                                                  ? LucideIcons.trash2
                                                  : LucideIcons.logOut,
                                              size: 28.sp,
                                              color: dark
                                                  ? AppColors.taskRedDark
                                                  : AppColors.taskRedLight),
                                        ),
                                      ),
                                      title: Text(
                                        role == GroupRole.admin
                                            ? "Delete Group"
                                            : "Request Removal",
                                        style: requestSent
                                            ? Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    color: dark
                                                        ? AppColors.greyDark
                                                        : AppColors.greyLight)
                                            : Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium,
                                      ),
                                      subtitle: Text(
                                          role == GroupRole.admin
                                              ? 'Remove this group from all members and archive its data'
                                              : requestSent
                                                  ? "Removal request sent to admins"
                                                  : "Notify admins that you want to be removed from this group",
                                          style: requestSent
                                              ? Theme.of(context)
                                                  .primaryTextTheme
                                                  .titleSmall
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w300,
                                                      color: dark
                                                          ? AppColors.greyDark
                                                          : AppColors.greyLight)
                                              : Theme.of(context)
                                                  .primaryTextTheme
                                                  .titleSmall
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w300)),
                                      trailing: requestSent
                                          ? SizedBox(
                                              width: 50.w,
                                              height: 40.h,
                                              child: AppTextButton(
                                                title: 'Withdraw',
                                                darkColor:
                                                    AppColors.primaryDark,
                                                lightColor: AppColors.primary,
                                                onPressed: () {
                                                  setState(() =>
                                                      requestSent = false);
                                                  _repository
                                                      .withdrawRemovalRequest(
                                                          widget.groupId, uid);
                                                },
                                              ),
                                            )
                                          : null,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      ]),
                )),
          )
        ])));
      },
    );
  }
}
