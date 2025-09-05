import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/router/get.router.dart';

class AllTasks extends StatelessWidget {
  const AllTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(
          height: 30.h,
        ),
        InkWell(
          borderRadius: BorderRadius.circular(20.r),
          onTap: () {
            Get.toNamed(AppRouter.addTask);
          },
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.transparent),
            child: Center(
              child: Icon(
                Iconsax.add,
                size: 28.sp,
              ),
            ),
          ),
        )
      ],
    );
  }
}
