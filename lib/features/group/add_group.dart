import 'dart:async';
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/group/add_members.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/group_repository.dart';
import 'package:productiv_mobile/features/tasks/providers/auth_provider.dart';
import 'package:productiv_mobile/model/group_model.dart';
import 'package:productiv_mobile/provider/group_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textformfield.dart';
import 'package:uuid/uuid.dart';

class AddGroupPage extends ConsumerStatefulWidget {
  const AddGroupPage({super.key});

  @override
  ConsumerState<AddGroupPage> createState() => _AddGroupPageState();
}

class _AddGroupPageState extends ConsumerState<AddGroupPage> {
  bool isPrivate = true;
  Color? selectedColor;
  File? selectedImage;
  int members = 1;
  int charCount = 0;
  bool enabled = true;
  int? gCount;
  OverlayEntry? todoOverlay;
  final TextEditingController gNameController = TextEditingController();
  final TextEditingController gDescriptionController = TextEditingController();
  final uuid = const Uuid();
  final ImagePicker _picker = ImagePicker();
  final GroupRepository _groupRepository = GroupRepository();
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<void> _pickImageFromGallery() async {
    try {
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
          if (mounted) {
            AppSnackbar.show(context, "File does not exist");
          }
        }
      } else {
        selectedImage = const AssetImage(group) as File;
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.show(context, "$e");
      }
    }
  }

  Future<void> _pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
          source: ImageSource.camera,
          maxWidth: 1800,
          maxHeight: 1800,
          imageQuality: 85);

      if (image != null) {
        setState(() {
          selectedImage = File(image.path);
          AppSnackbar.show(context, "Image selected");
        });
      } else {
        selectedImage = const AssetImage(group) as File;
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.show(context, "Error getting image: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    final groupNotifier = ref.watch(groupNotifierProvider);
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
        child: SingleChildScrollView(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                        shape: BoxShape.circle, color: Colors.transparent),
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
                  "Create Group",
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleLarge
                      ?.copyWith(
                        color: dark ? AppColors.primaryDark : AppColors.primary,
                      ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  width: 40.w,
                )
              ],
            ),
            SizedBox(height: 20.h),
            Text(
              'Group Name',
              style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                  color: dark ? AppColors.primaryDark : AppColors.primary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 10.h),
            SizedBox(height: 10.h),
            ValueListenableBuilder<TextEditingValue>(
                valueListenable: gNameController,
                builder: (context, value, child) {
                  int count = value.text.length;

                  return count > 20
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextField(
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(20)
                              ],
                              height: 55.h,
                              hint: 'Enter group name',
                              controller: gNameController,
                              borderColor: dark
                                  ? AppColors.warmRed
                                  : AppColors.warmRed.withValues(alpha: 0.5),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              '${value.text.length.toString()}/20 characters',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      color: dark
                                          ? AppColors.error
                                          : AppColors.error.withValues(alpha: 0.5),
                                      fontSize: 14.sp),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextField(
                              height: 55.h,
                              hint: 'Enter group name',
                              controller: gNameController,
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              '${value.text.length.toString()}/20 characters',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      color: dark
                                          ? AppColors.backgroundLight
                                              .withValues(alpha: 0.5)
                                          : AppColors.backgroundDark
                                              .withValues(alpha: 0.5),
                                      fontSize: 14.sp),
                            ),
                          ],
                        );
                }),
            SizedBox(height: 30.h),
            Text(
              'Group Description',
              style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                  color: dark ? AppColors.primaryDark : AppColors.primary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 10.h),
            ValueListenableBuilder<TextEditingValue>(
                valueListenable: gDescriptionController,
                builder: (context, value, child) {
                  int count = value.text.length;

                  return count > 50
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextField(
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(50)
                              ],
                              height: 55.h,
                              hint: 'Give a short description',
                              controller: gDescriptionController,
                              borderColor: dark
                                  ? AppColors.warmRed
                                  : AppColors.warmRed.withValues(alpha: 0.5),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              '${value.text.length.toString()}/50 characters',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      color: dark
                                          ? AppColors.error
                                          : AppColors.error.withValues(alpha: 0.5),
                                      fontSize: 14.sp),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextField(
                              height: 100.h,
                              maxLines: 2,
                              hint: 'Give a short description',
                              controller: gDescriptionController,
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              '${value.text.length.toString()}/50 characters',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      color: dark
                                          ? AppColors.backgroundLight
                                              .withValues(alpha: 0.5)
                                          : AppColors.backgroundDark
                                              .withValues(alpha: 0.5),
                                      fontSize: 14.sp),
                            ),
                          ],
                        );
                }),
            SizedBox(height: 30.h),
            Text(
              'Upload group Icon',
              style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                  color: dark ? AppColors.primaryDark : AppColors.primary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 60.h,
                  width: 60.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.r),
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: selectedImage != null
                            ? FileImage(selectedImage!)
                            : const AssetImage(noUser)),
                  ),
                ),
                SizedBox(width: 20.w),
                CustomIconButton(
                  onPressed: () {
                    showModalBottomSheet(
                        showDragHandle: true,
                        backgroundColor: dark
                            ? AppColors.backgroundDark
                            : AppColors.backgroundLight,
                        elevation: 6,
                        context: context,
                        builder: (BuildContext context) {
                          return SizedBox(
                            height: 250.h,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20.w, vertical: 8.h),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // SizedBox(height: 5.h),
                                  Text("Choose an image source",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleLarge),
                                  SizedBox(height: 30.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Material(
                                        borderRadius:
                                            BorderRadius.circular(30.r),
                                        color: Colors.transparent,
                                        child: Ink(
                                          width: 100.w,
                                          height: 100.w,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(30.r),
                                              border: Border.all(
                                                  width: 0.5.w,
                                                  color: dark
                                                      ? AppColors
                                                          .backgroundLight
                                                          .withValues(alpha: 0.5)
                                                      : AppColors.backgroundDark
                                                          .withValues(alpha: 0.5))),
                                          child: InkWell(
                                            borderRadius:
                                                BorderRadius.circular(30.r),
                                            splashFactory:
                                                InkRipple.splashFactory,
                                            onTap: () => _pickImageFromCamera(),
                                            child: Center(
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 20.w,
                                                    vertical: 12.h),
                                                child: Column(
                                                  children: [
                                                    Icon(
                                                      LucideIcons.camera,
                                                      color: dark
                                                          ? AppColors
                                                              .backgroundLight
                                                          : AppColors
                                                              .backgroundDark,
                                                    ),
                                                    SizedBox(
                                                      height: 20.h,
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
                                      SizedBox(height: 20.h),
                                      Material(
                                        borderRadius:
                                            BorderRadius.circular(30.r),
                                        color: Colors.transparent,
                                        child: Ink(
                                          width: 100.w,
                                          height: 100.w,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(30.r),
                                              border: Border.all(
                                                  width: 0.5.w,
                                                  color: dark
                                                      ? AppColors
                                                          .backgroundLight
                                                          .withValues(alpha: 0.5)
                                                      : AppColors.backgroundDark
                                                          .withValues(alpha: 0.5))),
                                          child: InkWell(
                                            borderRadius:
                                                BorderRadius.circular(30.r),
                                            splashFactory:
                                                InkRipple.splashFactory,
                                            onTap: () =>
                                                _pickImageFromGallery(),
                                            child: Center(
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 20.w,
                                                    vertical: 12.h),
                                                child: Column(
                                                  children: [
                                                    Icon(
                                                      LucideIcons.image,
                                                      color: dark
                                                          ? AppColors
                                                              .backgroundLight
                                                          : AppColors
                                                              .backgroundDark,
                                                    ),
                                                    SizedBox(
                                                      height: 20.h,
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
                  icon: Icon(
                    Iconsax.add,
                    color: dark
                        ? AppColors.backgroundDark
                        : AppColors.backgroundLight,
                  ),
                  height: 40.h,
                  width: 40.w,
                ),
              ],
            ),
            SizedBox(height: 30.h),
            Text(
              'Add Members',
              style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                  color: dark ? AppColors.primaryDark : AppColors.primary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 10.h),
            Align(
              alignment: Alignment.centerRight,
              child: CustomIconButton(
                onPressed: () {
                  Get.to(() => const AddMembersPage());
                },
                icon: Icon(
                  Iconsax.add,
                  color: dark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight,
                ),
                height: 40.h,
                width: 40.w,
              ),
            ),
            SizedBox(height: 30.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                  Material(
                      borderRadius: BorderRadius.circular(5.r),
                      color: Colors.transparent,
                      child: Ink(
                        width: 20.w,
                        height: 20.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary),
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                        child: InkWell(
                            borderRadius: BorderRadius.circular(5.r),
                            splashColor: dark
                                ? AppColors.greyDark.withValues(alpha: 0.3)
                                : AppColors.greyLight.withValues(alpha: 0.3),
                            splashFactory: InkSparkle.splashFactory,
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
                                      borderRadius: BorderRadius.circular(5.r),
                                      color: dark
                                          ? AppColors.primaryDark
                                          : AppColors.primary,
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.check,
                                        size: 18.sp,
                                        color: dark
                                            ? AppColors.backgroundDark
                                            : AppColors.backgroundLight,
                                      ),
                                    ))
                                : Container(
                                    width: 20.w,
                                    height: 20.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5.r),
                                      color: Colors.transparent,
                                    ),
                                  )),
                      )),
                  SizedBox(width: 30.w),
                  Text(
                    "Private",
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleLarge
                        ?.copyWith(
                            color: dark
                                ? AppColors.backgroundLight
                                : AppColors.backgroundDark),
                    textAlign: TextAlign.center,
                  ),
                ]),
                SizedBox(height: 20.h),
                Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                  Material(
                      borderRadius: BorderRadius.circular(5.r),
                      color: Colors.transparent,
                      child: Ink(
                        width: 20.w,
                        height: 20.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary),
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                        child: InkWell(
                            borderRadius: BorderRadius.circular(5.r),
                            splashColor: dark
                                ? AppColors.greyDark.withValues(alpha: 0.3)
                                : AppColors.greyLight.withValues(alpha: 0.3),
                            splashFactory: InkSparkle.splashFactory,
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
                                      borderRadius: BorderRadius.circular(5.r),
                                      color: Colors.transparent,
                                    ),
                                  )
                                : Container(
                                    width: 20.w,
                                    height: 20.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5.r),
                                      color: dark
                                          ? AppColors.primaryDark
                                          : AppColors.primary,
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.check,
                                        size: 18.sp,
                                        color: dark
                                            ? AppColors.backgroundDark
                                            : AppColors.backgroundLight,
                                      ),
                                    ))),
                      )),
                  SizedBox(width: 30.w),
                  Text(
                    "Public",
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleLarge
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
            SizedBox(
              width: double.infinity,
              height: 150.h,
              child: GridView.count(
                crossAxisCount: 5,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: List.generate(9, (index) {
                  final Color color = colors[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedColor = color;
                      });
                    },
                    child: Container(
                      width: 10.w,
                      height: 10.w,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                          color: color,
                          border: selectedColor == color
                              ? Border.all(
                                  width: 2.w,
                                  color: dark
                                      ? AppColors.primaryDark
                                      : AppColors.primary)
                              : Border.all(color: color)),
                    ),
                  );
                }),
              ),
            ),
            SizedBox(height: 10.h),
            ActionButton(
                title: 'Create Group',
                onTap: () async {
                  if (gNameController.text.isEmpty) {
                    AppSnackbar.show(context, "Please enter your group name.");
                    return;
                  } else {
                    try {
                      final id = _groupRepository.generateGroupId();
                      final creatorId = ref
                          .read(authProvider.notifier)
                          .uid!;

                      // final iconUrl =
                      //     await uploadGroupIcon(XFile(selectedImage!.path), id);
                      ref.read(groupNotifierProvider.notifier).addGroup(
                          GroupModel(
                              admins:
                                  ref
                                              .read(authProvider.notifier)
                                              .user !=
                                          null
                                      ? [creatorId]
                                      : [],
                              members:
                                  ref.read(authProvider.notifier).user !=
                                          null
                                      ? [creatorId]
                                      : [],
                              id: id,
                              groupCode: generateGroupCode(),
                              groupName: gNameController.text.trim(),
                              groupDescription:
                                  gDescriptionController.text.trim(),
                              isPrivate: isPrivate,
                              createdAt: DateTime.now(),
                              createdBy: creatorId,
                              groupIconUrl: '',
                              membersCount: members,
                              color: selectedColor!,
                              groupIconThumbUrl: ''));

                      Get.back();
                    } catch (e) {
                      AppSnackbar.show(context, "Error creating group: $e");
                    }
                  }
                })
          ],
        )),
      )),
    );
  }
}
