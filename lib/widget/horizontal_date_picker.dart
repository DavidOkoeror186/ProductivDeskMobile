import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class HorizontalDatePicker extends StatefulWidget {
  final DateTime initialDate;
  final Function(DateTime)? onDateSelected;
  final int daysToShow;
  const HorizontalDatePicker(
      {super.key,
      required this.initialDate,
      this.onDateSelected,
      this.daysToShow = 7});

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
    const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thurs', 'Fri', 'Sat'];
    return days[date.weekday % 7];
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container(
      height: 160.h,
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
                      child: Container(
                        height: 80.h,
                        width: 70.w,
                        margin: EdgeInsets.symmetric(horizontal: 5.w),
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                  color: dark
                                      ? AppColors.primaryDark.withOpacity(0.2)
                                      : AppColors.primary.withOpacity(0.2),
                                  blurRadius: 0.5,
                                  offset: const Offset(0, 3)),
                              BoxShadow(
                                  color: dark
                                      ? AppColors.primaryDark.withOpacity(0.2)
                                      : AppColors.primary.withOpacity(0.2),
                                  blurRadius: 0.5,
                                  offset: const Offset(3, 0)),
                              BoxShadow(
                                  color: dark
                                      ? AppColors.primaryDark.withOpacity(0.2)
                                      : AppColors.primary.withOpacity(0.2),
                                  blurRadius: 0.5,
                                  offset: const Offset(-3, 0)),
                              BoxShadow(
                                  color: dark
                                      ? AppColors.primaryDark.withOpacity(0.2)
                                      : AppColors.primary.withOpacity(0.2),
                                  blurRadius: 0.5,
                                  offset: const Offset(0, -3))
                            ],
                            borderRadius: BorderRadius.circular(20.r),
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8.0, vertical: 8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(_getDayName(date),
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleLarge
                                      ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: dark
                                              ? AppColors.backgroundDark
                                              : AppColors.backgroundLight)),
                              SizedBox(height: 4.h),
                              Text(
                                date.day.toString(),
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .displaySmall
                                    ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: dark
                                            ? AppColors.backgroundDark
                                            : AppColors.backgroundLight),
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                  : Padding(
                      padding: EdgeInsets.symmetric(vertical: 30.h),
                      child: Container(
                        height: 80.h,
                        width: 60.w,
                        margin: EdgeInsets.symmetric(horizontal: 5.w),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.r),
                            color: isSelected
                                ? dark
                                    ? AppColors.primaryDark
                                    : AppColors.primary
                                : dark
                                    ? AppColors.primaryDark.withOpacity(0.1)
                                    : AppColors.primary.withOpacity(0.1)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8.0, vertical: 8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(_getDayName(date),
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .titleMedium
                                      ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: isSelected
                                              ? dark
                                                  ? AppColors.backgroundDark
                                                  : AppColors.backgroundLight
                                              : dark
                                                  ? AppColors.primaryDark
                                                  : AppColors.primary)),
                              SizedBox(height: 2.h),
                              Text(date.day.toString(),
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .headlineSmall
                                      ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: isSelected
                                              ? dark
                                                  ? AppColors.backgroundDark
                                                  : AppColors.backgroundLight
                                              : dark
                                                  ? AppColors.primaryDark
                                                  : AppColors.primary)),
                            ],
                          ),
                        ),
                      ),
                    ),
            );
          }),
    );
  }
}
