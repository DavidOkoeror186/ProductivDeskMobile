import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class DeadlineContainer extends StatefulWidget {
  final VoidCallback? onPressed;
  const DeadlineContainer({super.key, this.onPressed});

  @override
  State<DeadlineContainer> createState() => _DeadlineContainerState();
}

class _DeadlineContainerState extends State<DeadlineContainer> {
  int selectedIndex = 0;
  final List<String> deadlines = [
    "Overdue",
    "Due Today",
    "Due Tomorrow",
    "Due This Week",
    "Due This Month",
    "Upcoming"
  ];
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        clipBehavior: Clip.none,
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          return Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: (){
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Container(
                  width: 100.w,
                  height: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: isSelected
                          ? dark
                              ? AppColors.primaryDark.withOpacity(0.2)
                              : AppColors.primary.withOpacity(0.2)
                          : dark
                              ? Colors.grey.shade100.withOpacity(0.5)
                              : Colors.grey.shade400.withOpacity(0.5)),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(deadlines[index],
                            style: isSelected
                                ? Theme.of(context)
                                    .primaryTextTheme
                                    .titleMedium
                                    ?.copyWith(
                                        color: isSelected
                                            ? dark
                                                ? AppColors.primaryDark
                                                : AppColors.primary
                                            : dark
                                                ? Colors.grey.shade100
                                                : Colors.grey.shade700)
                                : Theme.of(context)
                                    .primaryTextTheme
                                    .titleMedium
                                    ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? dark
                                                ? AppColors.primaryDark
                                                : AppColors.primary
                                            : dark
                                                ? Colors.grey.shade100
                                                : Colors.grey.shade700)),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.h)
            ],
          );
        });
  }
}
