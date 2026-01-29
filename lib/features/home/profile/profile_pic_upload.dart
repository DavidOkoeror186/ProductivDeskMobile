import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/services/auth_services.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textbutton.dart';
import 'package:uuid/uuid.dart';

class ProfilePicUploadPage extends ConsumerStatefulWidget {
  final String firstName;
  final String lastName;
  final DateTime doB;
  final String gender;
  final String emailAddress;
  final String password;
  final String confirmPassword;
  final XFile? profilePhoto;

  const ProfilePicUploadPage({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.doB,
    required this.gender,
    required this.emailAddress,
    required this.password,
    required this.confirmPassword,
    this.profilePhoto,
    required String id,
  });

  @override
  ConsumerState<ProfilePicUploadPage> createState() =>
      _ProfilePicUploadPageState();
}

class _ProfilePicUploadPageState extends ConsumerState<ProfilePicUploadPage> {
  XFile? selectedImage;
  final ImagePicker _picker = ImagePicker();
  final uuid = const Uuid();
  final _auth = AuthServices();

  Future<void> _selectProfilePictureFromCamera() async {
    final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1800,
        maxHeight: 1800,
        imageQuality: 85);

    try {
      if (image != null) {
        final File file = File(image.path);
        if (await file.exists()) {
          selectedImage = XFile(file.path);
        } else {
          if (mounted) {
            AppSnackbar.show(context, "File does not exist!");
          }
        }
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.show(context, "Error fetching image: $e");
      }
    }
  }

   Future<void> _selectProfilePictureFromGallery() async {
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
            selectedImage = XFile(file.path);
            AppSnackbar.show(context, "Image selected");
          });
        } else {
          if (mounted) {
            AppSnackbar.show(context, "File does not exist");
          }
        }
      } else {
        selectedImage = const AssetImage(noUser) as XFile;
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.show(context, "$e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: InkWell(
            borderRadius: BorderRadius.circular(100),
            onTap: () {
              Get.back();
            },
            child: Icon(CupertinoIcons.arrow_left,
                color: dark
                    ? AppColors.backgroundLight
                    : AppColors.backgroundDark),
          ),
          actions: [
            AppTextButton(
                title: 'Skip',
                onPressed: () {
                  Get.toNamed(AppRouter.navbar);
                })
          ],
        ),
        body: SafeArea(
            child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Add a profile photo',
                          style:
                              Theme.of(context).primaryTextTheme.headlineMedium,
                        ),
                        SizedBox(height: 20.h),
                        Text(
                          'Make your profile photo stand out by uploading a clear and friendly photo',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w300),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 20.h),
                        Stack(
                          children: [
                            Container(
                                width: 170.w,
                                height: 170.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: dark
                                          ? AppColors.primaryDark
                                          : AppColors.primary,
                                      width: 3),
                                ),
                                child: CircleAvatar(
                                    backgroundImage: selectedImage != null
                                        ? FileImage(File(selectedImage!.path))
                                        : const AssetImage(noUser)
                                            as ImageProvider)),
                            Positioned(
                                top: 100.h,
                                right: 10.w,
                                child: Material(
                                  borderRadius: BorderRadius.circular(100.r),
                                  color: Colors.transparent,
                                  child: Ink(
                                      width: 60.h,
                                      height: 60.w,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      child: InkWell(
                                        radius: 25.r,
                                        splashColor: dark
                                            ? AppColors.greyDark
                                                .withOpacity(0.3)
                                            : AppColors.greyLight
                                                .withOpacity(0.3),
                                        splashFactory: InkRipple.splashFactory,
                                        onTap: () {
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
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 20.w,
                                                            vertical: 8.h),
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        // SizedBox(height: 5.h),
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
                                                                        BorderRadius.circular(30
                                                                            .r),
                                                                    border: Border.all(
                                                                        width: 0.5
                                                                            .w,
                                                                        color: dark
                                                                            ? AppColors.backgroundLight.withOpacity(0.5)
                                                                            : AppColors.backgroundDark.withOpacity(0.5))),
                                                                child: InkWell(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              30.r),
                                                                  splashFactory:
                                                                      InkRipple
                                                                          .splashFactory,
                                                                  onTap: () =>
                                                                      _selectProfilePictureFromCamera(),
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
                                                                            LucideIcons.camera,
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
                                                                            style:
                                                                                Theme.of(context).primaryTextTheme.titleMedium,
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
                                                                        BorderRadius.circular(30
                                                                            .r),
                                                                    border: Border.all(
                                                                        width: 0.5
                                                                            .w,
                                                                        color: dark
                                                                            ? AppColors.backgroundLight.withOpacity(0.5)
                                                                            : AppColors.backgroundDark.withOpacity(0.5))),
                                                                child: InkWell(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              30.r),
                                                                  splashFactory:
                                                                      InkRipple
                                                                          .splashFactory,
                                                                  onTap: () =>
                                                                      _selectProfilePictureFromGallery(),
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
                                                                            LucideIcons.image,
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
                                                                            style:
                                                                                Theme.of(context).primaryTextTheme.titleMedium,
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
                                        child: Icon(
                                          CupertinoIcons.camera,
                                          size: 36,
                                          color: dark
                                              ? AppColors.backgroundDark
                                              : AppColors.backgroundLight,
                                        ),
                                      )),
                                ))
                          ],
                        ),
                        SizedBox(height: 300.h),
                        ActionButton(
                          title: 'Register',
                          onTap: () {
                            try {
                              // ref
                              //     .read(profileNotifierProvider.notifier)
                              //     .addProfile(ProfileModel(
                              //         id: uuid.v7(),
                              //         firstName: widget.firstName,
                              //         lastName: widget.lastName,
                              //         emailAddress: widget.emailAddress,
                              //         profilePhoto: widget.profilePhoto,
                              //         doB: widget.doB,
                              //         gender: widget.gender));
                              _auth.registerWithEmailAndPassword(
                                widget.emailAddress,
                                widget.password,
                                widget.firstName,
                                widget.lastName,
                                XFile(selectedImage!.path),
                              );
                              print(widget.firstName);
                              print(widget.lastName);
                            } on FirebaseAuthException catch (e) {
                              if (mounted) {
                                AppSnackbar.show(
                                    context, "Error registering: $e");
                              }
                            }
                            Get.toNamed(AppRouter.login);
                          },
                        )
                      ],
                    ),
                  ),
                ))));
  }
}
