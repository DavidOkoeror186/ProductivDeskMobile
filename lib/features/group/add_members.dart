import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class AddMembersPage extends StatefulWidget {
  const AddMembersPage({super.key});

  @override
  State<AddMembersPage> createState() => _AddMembersPageState();
}

class _AddMembersPageState extends State<AddMembersPage> {
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      body: Stack(
        children: [
              SafeArea(
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
                child: ListView(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                            Material(
                    borderRadius: BorderRadius.circular(50.r),
                    color: Colors.transparent,
                    child: Ink(
                      width: 40.w,
                      height: 40.h,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Colors.transparent),
                      child: InkWell(
                        radius: 40.r,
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
                    style: Theme.of(context).primaryTextTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(width: 40.w,)
                          ],),
                      
                          SizedBox(height: 20.h),
                      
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
                                      fontWeight: FontWeight.w500),
                            ),
                            SizedBox(height: 10.h),
                            CustomTextField(height: 55.h, hint: 'Enter group name'),
                            SizedBox(height: 30.h),
                             Text(
                            'Upload group Icon',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 10.h),
                          Align(
                            alignment: Alignment.centerRight,
                            child: CustomIconButton(
                              onPressed: () {
                                Get.toNamed(AppRouter.addContributors);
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
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 10.h),
                          Align(
                            alignment: Alignment.centerRight,
                            child: CustomIconButton(
                              onPressed: () {
                                Get.toNamed(AppRouter.addContributors);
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
                          ActionButton(title: 'Create Group', onTap: () {}),
                        ],
                      ),
              )),
              Positioned(
              top: 0,
              right: 0,
              left: 0,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    color: AppColors.backgroundDark.withOpacity(0.7)),
                child: Center(
                  child: Container(
                    width: 400.w,
                    height: 700.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: dark
                            ? AppColors.backgroundDark
                            : AppColors.backgroundLight,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 2,
                            spreadRadius: 3,
                            offset: const Offset(0, 5),
                          )
                        ]),
                    child: Padding(
                        padding: EdgeInsets.only(
                            left: 20.w, right: 20.w, bottom: 5.h),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              SizedBox(height: 20.h),
                              CustomTextField(
                                iconPresent: true,
                                prefixIcon:const Icon( Iconsax.search_normal),
                                      borderRadius: BorderRadius.circular(
                                         20.r),
                                      
                                      height: 40.h,
                                      hint: 'Search members...',
                                      ),
                             
                              SizedBox(height: 20.h),
                              Container(
                                width: double.infinity,
                                height: 500.h,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30.r),
                                    border: Border.all(
                                        color: dark
                                            ? AppColors.greyDark
                                            : AppColors.greyLight)),
                              ),
                              SizedBox(height: 20.h),
                              ActionButton(
                                  title: 'Done',
                                  onTap: () {
                                    Get.back();
                                  })
                            ],
                          ),
                        )),
                  ),
                ),
              ))
            ],
      ),
    );
  }
}
