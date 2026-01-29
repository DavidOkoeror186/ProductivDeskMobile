import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class MemberActionTile extends StatelessWidget {
  final String memberName;
  const MemberActionTile({super.key, required this.memberName});

  @override
  Widget build(BuildContext context) {
    final random = Random();
    final dark = HelperFunctions.isDarkMode(context);
    final List<Color> colors = [
      dark ? AppColors.taskNeutralDark : AppColors.taskNeutralLight,
      dark ? AppColors.taskBlueDark : AppColors.taskBlueLight,
      dark ? AppColors.taskGreenDark : AppColors.taskGreenLight,
      dark ? AppColors.taskOrangeDark : AppColors.taskOrangeLight,
      dark ? AppColors.taskRedDark : AppColors.taskRedLight,
      dark ? AppColors.taskPurpleDark : AppColors.taskPurpleLight,
      dark ? AppColors.taskTealDark : AppColors.taskTealLight,
      dark ? AppColors.taskIndigoDark : AppColors.taskIndigoLight,
      dark ? AppColors.taskPinkDark : AppColors.taskPinkLight,
    ];
    return ListTile(
      dense: true,
      leading: CircleAvatar(
        radius: 20.r,
        backgroundColor: colors[random.nextInt(colors.length)],
        child: Text(getInitials(memberName),
            style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                color:
                    dark ? AppColors.backgroundDark : AppColors.backgroundLight,
                fontWeight: FontWeight.w600)),
      ),
      title: Text(memberName,
          style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
              color:
                  dark ? AppColors.backgroundLight : AppColors.backgroundDark,
              fontWeight: FontWeight.w500)),
      trailing: PopupMenuButton<String>(
          borderRadius: BorderRadius.circular(20.r),
          offset: const Offset(0, 50),
          color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
          icon: Icon(Icons.more_vert,
              color: dark ? AppColors.primaryDark : AppColors.primary),
          itemBuilder: (context) {
            return [
              PopupMenuItem(
                value: 'makeAdmin',
                child: Text(
                  'Make Admin',
                  style:
                      Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                            color: dark
                                ? AppColors.backgroundLight
                                : AppColors.backgroundDark,
                          ),
                ),
              ),
              PopupMenuItem(
                value: 'remove',
                child: Text(
                  'Remove from group',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(
                          color: dark
                              ? AppColors.warmRed
                              : AppColors.warmRed.withOpacity(0.5)),
                ),
              ),
            ];
          }),
    );
  }
}
