import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:productiv_mobile/features/group/add_members.dart';
import 'package:productiv_mobile/model/group_model.dart';
import 'package:productiv_mobile/provider/group_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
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
  final ImagePicker _picker = ImagePicker();
  File? selectedImage;
  

  
  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 1800,
          maxHeight: 1800,
          imageQuality: 85);

      if (image != null) {
        setState(() {
          selectedImage = File(image.path);
          AppSnackbar.show(context, "Image selected");
        });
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
            Align(
              alignment: Alignment.centerRight,
              child: CustomIconButton(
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
                          height: 300.h,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // SizedBox(height: 5.h),
                              Text("Choose an image source",
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleLarge),
                              SizedBox(height: 30.h),
                              ListTile(
                                leading: Icon(
                                  Iconsax.camera,
                                  color: dark
                                      ? AppColors.backgroundLight
                                      : AppColors.backgroundDark,
                                ),
                                title: Text(
                                  "Take a photo",
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium,
                                ),
                                onTap: () {
                                  _pickImageFromCamera();
                                },
                              ),
                              SizedBox(height: 20.h),
                              ListTile(
                                leading: Icon(
                                  Iconsax.image,
                                  color: dark
                                      ? AppColors.backgroundLight
                                      : AppColors.backgroundDark,
                                ),
                                title: Text(
                                  "Choose from gallery",
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium,
                                ),
                                onTap: () {
                                  _pickImageFromGallery();
                                },
                              )
                            ],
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
                              isAdmin: true));
                    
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
