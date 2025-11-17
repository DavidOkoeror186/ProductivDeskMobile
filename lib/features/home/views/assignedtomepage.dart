import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/widget/assigned_by_me_card.dart';

class AssignedToMePage extends StatelessWidget {
  const AssignedToMePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(height: 20.h),
        const AssignedByMeCard(
          taskTitle: 'Edit Worksheet',
          taskDateRange: "www",
        ),
        SizedBox(
          height: 20.h,
        ),
        const AssignedByMeCard(
          taskTitle: 'Deliver STEAM kit',
          taskDateRange: "www",
        ),
        SizedBox(
          height: 20.h,
        ),
        const AssignedByMeCard(
          taskTitle: 'Edit Worksheet',
          taskDateRange: "www",
        ),
        SizedBox(
          height: 20.h,
        ),
        const AssignedByMeCard(
          taskTitle: 'Edit Worksheet',
          taskDateRange: "www",
        ),
        SizedBox(
          height: 20.h,
        ),
        const AssignedByMeCard(
          taskTitle: 'Edit Worksheet',
          taskDateRange: "www",
        ),
        SizedBox(
          height: 20.h,
        ),
        const AssignedByMeCard(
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
