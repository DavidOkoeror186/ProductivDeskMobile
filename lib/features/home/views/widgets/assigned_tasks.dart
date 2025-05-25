import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

class AssignedTasks extends StatelessWidget {
  final String bgImage;
  final int daysLeft;
  final String taskName;
  final VoidCallback onPressed;
  const AssignedTasks(
      {super.key,
      required this.bgImage,
      required this.daysLeft,
      required this.taskName,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: 140.w,
        height: 188.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            image:
                DecorationImage(image: AssetImage(bgImage), fit: BoxFit.cover)
            // color: dark ? AppColors.primaryDark : AppColors.primary,
            ),
        child: Stack(children: [
          Positioned(
              top: 15.h,
              right: 10.h,
              child: Container(
                width: 70.w,
                height: 20.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: AppColors.white),
                child: Center(
                  child: Text(
                    '$daysLeft left',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleSmall
                        ?.copyWith(color: AppColors.primaryDark),
                  ),
                ),
              )),
          Positioned(
              top: 50.h,
              left: 8.w,
              child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 120.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          taskName,
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(
                                  color: AppColors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 30),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Progress',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .labelMedium
                                    ?.copyWith(color: AppColors.white)),
                            SizedBox(
                              width: 120.w,
                              height: 20.h,
                              child: SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                      thumbShape: SliderComponentShape.noThumb),
                                  child: Slider(
                                    value: 50,
                                    onChanged: (value) {},
                                    min: 0,
                                    max: 100,
                                    activeColor: AppColors.white,
                                    inactiveColor:
                                        AppColors.white.withOpacity(0.2),
                                  )),
                            ),
                            Row(
                              children: [
                                const SizedBox(width: 90),
                                Text('50%',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .labelMedium
                                        ?.copyWith(color: AppColors.white)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ))),
        ]),
      ),
    );
  }
}
