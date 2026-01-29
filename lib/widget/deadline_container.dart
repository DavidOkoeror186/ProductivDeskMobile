import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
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
  ];
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        clipBehavior: Clip.none,
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          return Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Container(
                  width: 140.w,
                  height: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      border: Border.all(
                          color: dark
                              ? AppColors.backgroundLight.withOpacity(0.3)
                              : AppColors.backgroundDark.withOpacity(0.3))
                      // color: isSelected
                      //     ? dark
                      //         ? AppColors.primaryDark.withOpacity(0.2)
                      //         : AppColors.primary.withOpacity(0.2)
                      //     : dark
                      //         ? Colors.grey.shade100.withOpacity(0.5)
                      //         : Colors.grey.shade400.withOpacity(0.5)
                      ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _getIcon(
                              context,
                              deadlines[index] == 'Overdue'
                                  ? "Overdue"
                                  : deadlines[index] == 'Due Today'
                                      ? 'Due Today'
                                      : deadlines[index] == 'Due Tomorrow'
                                          ? 'Due Tomorrow'
                                          : ''),
                          AutoSizeText(deadlines[index],
                              minFontSize: 12,
                              maxFontSize: 18,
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
                          Container(
                            width: 20.w,
                            height: 20.h,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: dark
                                    ? AppColors.backgroundLight
                                        .withOpacity(0.05)
                                    : AppColors.backgroundDark
                                        .withOpacity(0.05)),
                            child: Center(
                              child: Text('2',
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleSmall
                                      ?.copyWith(
                                          color: _getNumberColor(
                                              context,
                                              deadlines[index] == 'Overdue'
                                                  ? 'Overdue'
                                                  : deadlines[index] ==
                                                          'Due Today'
                                                      ? 'Due Today'
                                                      : deadlines[index] ==
                                                              'Due Tomorrow'
                                                          ? 'Due Tomorrow'
                                                          : ''))),
                            ),
                          )
                        ],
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

Widget _getIcon(BuildContext context, String value) {
  final dark = HelperFunctions.isDarkMode(context);
  switch (value) {
    case 'Overdue':
      return Icon(
        MdiIcons.calendarAlertOutline,
        size: 16.sp,
        color: dark ? AppColors.taskRedDark : AppColors.taskRedLight,
      );
    case 'Due Today':
      return Icon(
        MdiIcons.clockOutline,
        size: 16.sp,
        color: dark ? AppColors.taskOrangeDark : AppColors.taskOrangeLight,
      );
    case 'Due Tomorrow':
      return Icon(
        MdiIcons.calendarOutline,
        size: 16.sp,
        color: dark ? AppColors.taskBlueDark : AppColors.taskBlueLight,
      );
    default:
      return Container();
  }
}

Color _getNumberColor(BuildContext context, String value) {
  final dark = HelperFunctions.isDarkMode(context);

  switch (value) {
    case 'Overdue':
      return dark ? AppColors.taskRedDark : AppColors.taskRedLight;
    case 'Due Today':
      return dark ? AppColors.taskOrangeDark : AppColors.taskOrangeLight;
    case 'Due Tomorrow':
      return dark ? AppColors.taskBlueDark : AppColors.taskBlueLight;
    default:
      return Colors.black;
  }
}
