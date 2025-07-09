import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class CustomDropdown extends StatefulWidget {
  final List<String> items;
  final String title;
  final double? width;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.title,
    this.width,
  });

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  String? selectedValue;

  @override
  void initState() {
    super.initState();
    // Add null safety check
    if (widget.items.isNotEmpty) {
      selectedValue = widget.items[0];
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    // Add safety check - return error widget if items is empty
    if (widget.items.isEmpty) {
      return Container(
        width: 180.w,
        height: 71.h,
        decoration: BoxDecoration(
          color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: dark ? AppColors.greyLight : AppColors.greyDark,
          ),
        ),
        child: Center(
          child: Text(
            'No items',
            style: Theme.of(context).primaryTextTheme.labelMedium,
          ),
        ),
      );
    }

    return Container(
      width: widget.width ?? 180.w,
      height: 60.h,
      decoration: BoxDecoration(
        color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: dark ? AppColors.greyLight : AppColors.greyDark,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10.w, top: 8.h),
            child: Text(
              widget.title,
              style: Theme.of(context).primaryTextTheme.labelMedium?.copyWith(
                    color: dark ? AppColors.greyLight : AppColors.greyDark,
                  ),
            ),
          ),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton2<String>(
                dropdownStyleData: DropdownStyleData(
                  decoration: BoxDecoration(
                    color: dark
                        ? AppColors.backgroundDark
                        : AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                menuItemStyleData: MenuItemStyleData(
                  padding: EdgeInsets.only(left: 10.w, right: 10.w),
                ),
                iconStyleData: IconStyleData(
                  icon: Icon(
                    Icons.arrow_drop_down,
                    color: dark
                        ? AppColors.backgroundLight
                        : AppColors.backgroundDark,
                  ),
                ),
                value: selectedValue,
                isExpanded: true,
                items: widget.items.map((String value) {
                  return DropdownMenuItem<String>(
                    alignment: AlignmentDirectional.centerStart,
                    value: value,
                    child: Text(
                      value,
                      style: Theme.of(context).primaryTextTheme.titleMedium,
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      selectedValue = newValue;
                    });
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
