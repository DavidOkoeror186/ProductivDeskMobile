import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/group/add_members.dart';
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
  final gNameController = TextEditingController();
  final uuid = const Uuid();
  Color? selectedColor;
  final ImagePicker _picker = ImagePicker();
  File? selectedImage;
  int members = 1;

  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 1800,
          maxHeight: 1800,
          imageQuality: 85);

      if (image != null) {
        final file = File(image.path);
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
        selectedImage = const AssetImage(noUser) as File;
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
        selectedImage = const AssetImage(noUser) as File;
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
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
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

    return Scaffold(
      key: scaffoldKey,
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
        child: ListView(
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
                          ? AppColors.greyDark.withOpacity(0.5)
                          : AppColors.greyLight.withOpacity(0.5),
                      splashFactory: InkSparkle.splashFactory,
                      borderRadius: BorderRadius.circular(50.r),
                      onTap: () {
                        Get.back();
                      },
                      child: Center(
                        child: Icon(
                          Icons.arrow_back_ios_new,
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
            CustomTextField(
                height: 55.h,
                hint: 'Enter group name',
                controller: gNameController),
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
                                                          .withOpacity(0.5)
                                                      : AppColors.backgroundDark
                                                          .withOpacity(0.5))),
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
                                                          .withOpacity(0.5)
                                                      : AppColors.backgroundDark
                                                          .withOpacity(0.5))),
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
                                ? AppColors.greyDark.withOpacity(0.3)
                                : AppColors.greyLight.withOpacity(0.3),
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
                                ? AppColors.greyDark.withOpacity(0.3)
                                : AppColors.greyLight.withOpacity(0.3),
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
              height: 350.h,
              child: GridView.count(
                crossAxisCount: 5,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: List.generate(18, (index) {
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
            SizedBox(height: 30.h),
            ActionButton(
                title: 'Create Group',
                onTap: () {
                  if (gNameController.text.isEmpty) {
                    AppSnackbar.show(context, "Please enter your group name.");
                    return;
                  } else {
                    try {
                      ref.read(groupNotifierProvider.notifier).addGroup(
                          AdminGroupModel(
                              id: uuid.v7(),
                              groupName: gNameController.text.trim(),
                              isPrivate: isPrivate,
                              dateCreated: DateTime.now(),
                              groupIcon: selectedImage!,
                              isAdmin: true,
                              members: members, color: selectedColor!));

                      Get.back();
                    } catch (e) {
                      print("$e");
                    }
                  }
                }),
          ],
        ),
      )),
    );
  }
}
