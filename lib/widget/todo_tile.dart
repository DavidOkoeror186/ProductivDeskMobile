import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class TodoTile extends StatefulWidget {
  final String todoTitle;
  final String todoId;
  const TodoTile({super.key, required this.todoTitle, required this.todoId});

  @override
  State<TodoTile> createState() => _TodoTileState();
}

class _TodoTileState extends State<TodoTile> {
     bool isSelected= false;
  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return InkWell(
      radius: 60.r,
      onTap: (){
        setState(() {
          isSelected = !isSelected;
        });
      },
child: Container(
        width: double.infinity,
        height: 70.h,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            color: dark
                ? AppColors.primaryDark.withOpacity(0.3)
                : AppColors.primary.withOpacity(0.2),
          ),
        ),
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AutoSizeText(
                  widget.todoTitle,
                  maxLines: 1,
                  style: Theme.of(context).primaryTextTheme.titleMedium,
                ),
                Icon(
                 
                 isSelected ? Icons.radio_button_checked : Icons.radio_button_off_outlined,
                  color: dark ? AppColors.primaryDark : AppColors.primary,
                  size: 28.sp,
                ),
              ],
            )))
    );
  }
}
