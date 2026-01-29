import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/task_card.dart';

class AssignedToMePage extends StatelessWidget {
  const AssignedToMePage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return ListView(
      clipBehavior: Clip.none,
      children: [
        SizedBox(height: 20.h),
        TaskCard(
          taskColor: dark ? AppColors.taskGreenDark : AppColors.taskGreenLight,
          taskTitle: 'Edit Worksheet',
          taskDateRange: "www",
        ),
        SizedBox(
          height: 20.h,
        ),
      ],
    );
  }
}
