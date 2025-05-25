import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class AddTodo extends StatelessWidget {
  const AddTodo({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? AppColors.primaryDark : AppColors.primary,
      body: Stack(
        children: [
          SafeArea(
            child: ListView(
              children: [
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Container(
                            width: 40.w,
                            height: 40.h,
                            decoration: BoxDecoration(
                              color: AppColors.backgroundLight,
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            child: Icon(CupertinoIcons.arrow_left,
                                color: dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight)),
                      ),
                      Text(
                        'Add Task',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .titleLarge
                            ?.copyWith(
                                color: dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        width: 30.w,
                      )
                    ],
                  ),
                ),
                SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 50.h,
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height,
                            decoration: BoxDecoration(
                              color: dark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(50.r),
                                  topRight: Radius.circular(50.r)),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 30.w, vertical: 40.h),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Start',
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500,
                                                    color: dark
                                                        ? AppColors.primaryDark
                                                        : AppColors.primary),
                                          ),
                                          SizedBox(height: 10.h),
                                          InkWell(
                                            onTap: () {},
                                            child: Container(
                                              width: 170.w,
                                              height: 50.h,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: Colors.grey)),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  Icon(
                                                      CupertinoIcons
                                                          .calendar_today,
                                                      color: dark
                                                          ? AppColors
                                                              .primaryDark
                                                          : AppColors.primary),
                                                  Text('May-01-2025',
                                                      style: Theme.of(context)
                                                          .primaryTextTheme
                                                          .labelMedium)
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'End',
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500,
                                                    color: dark
                                                        ? AppColors.primaryDark
                                                        : AppColors.primary),
                                          ),
                                          SizedBox(height: 10.h),
                                          InkWell(
                                            onTap: () {},
                                            child: Container(
                                              width: 170.w,
                                              height: 50.h,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: Colors.grey)),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  Icon(
                                                      CupertinoIcons
                                                          .calendar_today,
                                                      color: dark
                                                          ? AppColors
                                                              .primaryDark
                                                          : AppColors.primary),
                                                  Text('May-01-2025',
                                                      style: Theme.of(context)
                                                          .primaryTextTheme
                                                          .labelMedium)
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 30.h),
                                  Expanded(
                                      child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Title',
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
                                      const CustomTextField(
                                          hint: 'Enter Task Title'),
                                      SizedBox(height: 30.h),
                                      Text(
                                        'Description',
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
                                      CustomTextField(
                                          hint: 'Enter task desctiption',
                                          maxLines: 15,
                                          height: 200.h),
                                      SizedBox(height: 30.h),
                                      Text(
                                        'To do List',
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
                                            Get.toNamed(AppRouter.addTodo);
                                          },
                                          icon: Icon(
                                            CupertinoIcons.add,
                                            color: dark
                                                ? AppColors.backgroundLight
                                                : AppColors.backgroundDark,
                                          ),
                                          height: 40.h,
                                          width: 40.w,
                                        ),
                                      ),
                                      SizedBox(height: 50.h),
                                      ActionButton(
                                        onTap: () {},
                                        title: 'Create Task',
                                      )
                                    ],
                                  ))
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ))
              ],
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            left: 0,
              child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: 
                     AppColors.backgroundDark.withOpacity(0.7)),
                    child: Center(
                      child: Container(
                        width:350.w,
                        height: 350.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 2,
                              spreadRadius: 3,
                              offset: const Offset(0, 5),
                              

                            )
                          ]
                        ),
                        child: Padding(padding: EdgeInsets.symmetric(horizontal: 20.w, vertical:40.h), child: SingleChildScrollView(
                          child: Column(
                          children: [
                            SizedBox(height: 20.h),
                            CustomTextField(hint: 'Enter Todo...', borderColor: dark ? AppColors.primaryDark : AppColors.primary),
                            SizedBox(height:40.h),
                            ActionButton(title: 'Add Todo', onTap: (){
                              Get.back();
                            },),
                            SizedBox(height: 20.h),
                            ActionButton(title: 'Cancel', onTap: (){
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
