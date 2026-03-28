import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class MemberActionTile extends StatefulWidget {
  final String memberName;
  final bool assignable;
  const MemberActionTile(
      {super.key, required this.memberName, this.assignable = false});

  @override
  State<MemberActionTile> createState() => _MemberActionTileState();
}

class _MemberActionTileState extends State<MemberActionTile> {
  bool isSelected = false;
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
        child: Text(getInitials(widget.memberName),
            style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                color:
                    dark ? AppColors.backgroundDark : AppColors.backgroundLight,
                fontWeight: FontWeight.w600)),
      ),
      title: Text(widget.memberName,
          style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
              color:
                  dark ? AppColors.backgroundLight : AppColors.backgroundDark,
              fontWeight: FontWeight.w500)),
      trailing: widget.assignable
          ? IconButton(
              onPressed: () {
                setState(() {
                  isSelected = !isSelected;
                });
              },
              icon: Icon(
                isSelected ? MdiIcons.radioboxMarked: MdiIcons.radioboxBlank,
                color: dark ? AppColors.primaryDark : AppColors.primary,
              ))
          : PopupMenuButton<String>(
              borderRadius: BorderRadius.circular(20.r),
              offset: const Offset(0, 50),
              color:
                  dark ? AppColors.backgroundDark : AppColors.backgroundLight,
              icon: Icon(Icons.more_vert,
                  color: dark ? AppColors.primaryDark : AppColors.primary),
              itemBuilder: (context) {
                return [
                  PopupMenuItem(
                    value: 'makeAdmin',
                    child: Text(
                      'Make Admin',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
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
