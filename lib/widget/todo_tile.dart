import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class TodoTile extends StatefulWidget {
  final String todoTitle;
  final String todoId;
  final Color? todoColor;
  final VoidCallback? onTap;
  final bool? isSelected;
  final bool enabled;
  const TodoTile(
      {super.key,
      required this.todoTitle,
      this.todoColor,
      this.isSelected,
      this.onTap,
      required this.todoId,
      required this.enabled});

  @override
  State<TodoTile> createState() => _TodoTileState();
}

class _TodoTileState extends State<TodoTile> {
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    return widget.enabled
        ? InkWell(
            radius: 60.r,
            onTap: widget.onTap!,
            child: Container(
                width: double.infinity,
                height: 70.h,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(30.r),
                  border: Border.all(color: widget.todoColor!.withValues(alpha: 0.2)),
                ),
                child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AutoSizeText(
                          widget.todoTitle,
                          maxLines: 1,
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                        ),
                        Icon(
                          widget.isSelected!
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off_outlined,
                          color: widget.todoColor,
                          size: 28.sp,
                        ),
                      ],
                    ))))
        : Container(
            width: double.infinity,
            height: 70.h,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(30.r),
              border: Border.all(
                  color: dark
                      ? AppColors.primaryDark.withValues(alpha: 0.2)
                      : AppColors.primary.withValues(alpha: 0.2)),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              child: Align(
                alignment: Alignment.centerLeft,
                child: AutoSizeText(
                  widget.todoTitle,
                  maxLines: 1,
                  style: Theme.of(context).primaryTextTheme.titleMedium,
                ),
              ),
            ));
  }
}
