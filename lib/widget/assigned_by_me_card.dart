import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class AssignedByMeCard extends StatefulWidget {
  final String taskTitle;
  const AssignedByMeCard({super.key, required this.taskTitle});

  @override
  State<AssignedByMeCard> createState() => _AssignedByMeCardState();
}

class _AssignedByMeCardState extends State<AssignedByMeCard> {
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    return Container(
        width: double.infinity,
        height: 250.h,
        decoration: BoxDecoration(
            border: Border.all(
                color: dark
                    ? AppColors.primaryDark.withOpacity(0.2)
                    : AppColors.primary.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(20.r)),
        child: Stack(
          children: [
            Positioned(
                bottom: 3.h,
                right: 20.w,
                child: Text(
                  'Feb,10 - Feb, 12',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(
                          color:
                              dark ? AppColors.primaryDark : AppColors.primary,
                          fontWeight: FontWeight.w300),
                )),
            Row(children: [
              Container(
                width: 4.w,
                height: 100.h,
                margin: EdgeInsets.only(left: 0.w, top: 10.h),
                decoration: BoxDecoration(
                    color: dark ? AppColors.primaryDark : AppColors.primary),
              ),
              Expanded(
                child: Padding(
                    padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 5.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(widget.taskTitle,
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .titleLarge
                                    ?.copyWith(
                                        color: dark
                                            ? AppColors.primaryDark
                                            : AppColors.primary)),
                            PopupMenuButton<String>(
                                color: dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                offset: const Offset(0, 50),
                                icon: Icon(
                                  Iconsax.more,
                                  color: dark
                                      ? AppColors.primaryDark.withOpacity(0.5)
                                      : AppColors.primary.withOpacity(0.5),
                                ),
                                itemBuilder: (context) {
                                  return <PopupMenuEntry<String>>[
                                    PopupMenuItem<String>(
                                      value: 'Edit',
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _getIcon(context, 'Edit'),
                                          Text(
                                            'Edit',
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    color: dark
                                                        ? AppColors.primaryDark
                                                        : AppColors.primary),
                                          ),
                                        ],
                                      ),
                                    ),
                                    PopupMenuItem<String>(
                                      value: 'View',
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _getIcon(context, 'View'),
                                          Text(
                                            'View',
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    color: dark
                                                        ? AppColors.primaryDark
                                                        : AppColors.primary),
                                          ),
                                        ],
                                      ),
                                    ),
                                    PopupMenuItem<String>(
                                      value: 'Delete',
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _getIcon(context, 'Delete'),
                                          Text(
                                            'Delete',
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    color: dark
                                                        ? AppColors.warmRed
                                                        : AppColors.warmRed
                                                            .withOpacity(0.7)),
                                          ),
                                        ],
                                      ),
                                    )
                                  ];
                                },
                                onSelected: (value) {
                                  switch (value) {
                                    case 'Edit':
                                      Get.toNamed(AppRouter.editTask);

                                    case 'View':
                                      Get.toNamed(AppRouter.assignedTaskInfo);

                                    case 'Delete':
                                  }
                                })
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Expanded(
                          
                            child: AutoSizeText(
                              'User Experience (UX) is the essence of digital interaction, covering everything from screens and touchpoints to sounds and lights. Its evolution, from graphical interfaces to a multidisciplinary field, shapes modern best practices and defines a dedicated profession.',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w300),
                                  textAlign: TextAlign.start
                                  
                            ),
                          ),
                        
                      ],
                    )),
              )
            ]),
          ],
        ));
  }
}

Widget _getIcon(BuildContext context, String value) {
  final dark = HelperFunctions.isDarkMode(context);
  switch (value) {
    case 'Edit':
      return Icon(
        LucideIcons.pencil,
        color: dark ? AppColors.primaryDark : AppColors.primary,
      );
    case 'View':
      return Icon(LucideIcons.eye,
          color: dark ? AppColors.primaryDark : AppColors.primary);
    case 'Delete':
      return Icon(LucideIcons.trash,
          color: dark ? AppColors.warmRed : AppColors.warmRed.withOpacity(0.7));
    default:
      return Container();
  }
}
