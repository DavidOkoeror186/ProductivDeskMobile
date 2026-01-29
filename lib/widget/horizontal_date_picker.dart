import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class HorizontalDatePicker extends StatefulWidget {
  final DateTime initialDate;
  final Function(DateTime)? onDateSelected;
  final int daysToShow;
  final Color? color;
  const HorizontalDatePicker(
      {super.key,
      required this.initialDate,
      this.onDateSelected,
      this.daysToShow = 7,
      required this.color});

  @override
  State<HorizontalDatePicker> createState() => _HorizontalDatePickerState();
}

class _HorizontalDatePickerState extends State<HorizontalDatePicker> {
  late DateTime selectedDate;
  late List<DateTime> dates;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.initialDate;
    _generateDates();
  }

  void _generateDates() {
    dates = [];
    DateTime startDate = widget.initialDate
        .subtract(Duration(days: (widget.daysToShow / 2).floor()));
    for (int i = 0; i < widget.daysToShow; i++) {
      dates.add(startDate.add(Duration(days: i)));
    }
  }

  String _getDayName(DateTime date) {
    const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    return days[date.weekday % 7];
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container(
      height: 150.h,
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          // physics: const NeverScrollableScrollPhysics(),
          itemCount: dates.length,
          itemBuilder: (context, index) {
            final date = dates[index];
            final isSelected = date.day == selectedDate.day &&
                date.month == selectedDate.month &&
                date.year == selectedDate.year;
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedDate = date;
                });
                widget.onDateSelected?.call(date);
              },
              child: isSelected
                  ? Padding(
                      padding: EdgeInsets.symmetric(vertical: 15.h),
                      child: Material(
                        borderRadius: BorderRadius.circular(40.r),
                        elevation: 7,
                        child: Ink(
                          height: 40.h,
                          width: 50.w,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40.r),
                              color: widget.color),
                          child: Padding(
                            padding:
                                EdgeInsets.only(left: 8.w, right: 8.w, top: 15.h),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(_getDayName(date),
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleMedium
                                        ?.copyWith(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold,
                                            color: dark
                                                ? AppColors.backgroundDark
                                                : AppColors.backgroundLight)),
                                SizedBox(height: 4.h),
                                Container(
                                  width: 100.w,
                                  height: 40.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(40.r),
                                    color: dark ? AppColors.backgroundDark : AppColors.backgroundLight
                                  ),
                                  child: Center(
                                    child: Text(
                                      date.day.toString(),
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleLarge
                                          ?.copyWith(
                                              fontWeight: FontWeight.w300,
                                              color: dark
                                                  ? AppColors.backgroundLight
                                                  : AppColors.backgroundDark),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  : Padding(
                      padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 5.w),
                      child: Material(
                        borderRadius: BorderRadius.circular(40.r),
                        elevation: 4, 
                        child: Ink(
                          height: 50.h,
                          width: 50.w,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40.r),
                              color: dark ? AppColors.backgroundDark : AppColors.backgroundLight),
                          child: Padding(
                            padding:
                                EdgeInsets.only(left: 8.w, right: 8.w, top: 15.h),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(_getDayName(date),
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleMedium
                                        ?.copyWith(
                                            fontSize: 14.sp,
                                            color: dark
                                                ? AppColors.backgroundLight
                                                : AppColors.backgroundDark)),
                                SizedBox(height: 4.h),
                                Container(
                                  width: 80.w,
                                  height: 40.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(40.r),
                                    color: dark ? AppColors.backgroundDark : AppColors.backgroundLight
                                  ),
                                  child: Center(
                                    child: Text(
                                      date.day.toString(),
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleLarge
                                          ?.copyWith(
                                              fontWeight: FontWeight.w300,
                                              color: dark
                                                  ? AppColors.backgroundLight
                                                  : AppColors.backgroundDark),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
            );
          }),
    );
  }
}
