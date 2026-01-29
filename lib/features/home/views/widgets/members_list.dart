import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

import 'package:productiv_mobile/utils/helpers.dart';

class MembersList extends StatelessWidget {
  final List<String> membersImages;
  final int maxVisible;
  final Color? color;
  final List<String> names;
  final double? mainHeight;
  final double? mainWidth;
  final double? avatarHeight;
  final double? avatarWidth;
  final bool isGrid;

  const MembersList(
      {super.key,
      required this.membersImages,
      required this.maxVisible,
      required this.names,
      required this.isGrid,
      this.avatarHeight,
      this.avatarWidth,
      this.mainHeight,
      this.mainWidth,
      this.color});

  @override
  Widget build(BuildContext context) {
    final int extraCount = membersImages.length - maxVisible;
    final dark = HelperFunctions.isDarkMode(context);
    return SizedBox(
        width: mainWidth ?? 150.w,
        height: mainHeight ?? 50.h,
        child: Center(
          child: Stack(
              children: List.generate(
                  (membersImages.length > maxVisible)
                      ? maxVisible + 1
                      : membersImages.length, (index) {
            if (index == maxVisible && extraCount > 0) {
              return Positioned(
                  left: isGrid ? index * 25 : index * 33,
                  child: Container(
                    width: avatarWidth ?? 40.w,
                    height: avatarHeight ?? 40.h,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: dark
                              ? AppColors.backgroundDark
                              : AppColors.backgroundLight),
                      shape: BoxShape.circle,
                      color: dark ? AppColors.greyLight : AppColors.greyDark,
                    ),
                    child: Center(
                      child: Text("$extraCount+",
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleSmall
                              ?.copyWith(color: AppColors.backgroundLight)),
                    ),
                  ));
            }
            return Positioned(
                 left: isGrid ? index * 25 : index * 33,
                child: Container(
                    width: avatarWidth ?? 40.w,
                    height: avatarHeight ?? 40.h,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: dark
                                ? AppColors.backgroundDark
                                : AppColors.backgroundLight)),
                    child: CircleAvatar(
                      radius: 15.r,
                      backgroundColor: color,
                      child: Center(
                        child: Text(
                          getInitials(names[index]),
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                        ),
                      ),
                    )));
          })),
        ));
  }
}
