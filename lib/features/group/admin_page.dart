import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/features/group/group_card.dart';
import 'package:productiv_mobile/provider/group_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class AdminPage extends ConsumerStatefulWidget {
  const AdminPage({super.key});

  @override
  ConsumerState<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends ConsumerState<AdminPage> {
  String _formatDate(DateTime date) {
    const months = [
      "",
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return "${date.day} ${months[date.month]} ${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    final groupNotifier = ref.watch(groupNotifierProvider);
    final dark = HelperFunctions.isDarkMode(context);
    final List<String> membersImages = [
      noUser,
      noUser,
      noUser,
      noUser,
      noUser,
      noUser,
      noUser,
      noUser,
      noUser
    ];
    return Scaffold(
      body: ListView(children: [
        SizedBox(
          width: double.infinity,
          height: 40.h,
          child: Align(
              alignment: Alignment.centerRight,
              child: Material(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.transparent,
                child: Ink(
                  width: 35.w,
                  height: 35.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: Colors.transparent,
                  ),
                  child: InkWell(
                    splashColor: dark
                        ? AppColors.greyDark.withOpacity(0.2)
                        : AppColors.greyLight.withOpacity(0.2),
                    splashFactory: InkSparkle.splashFactory,
                    borderRadius: BorderRadius.circular(20.r),
                    onTap: () {
                      if (groupNotifier.isEmpty) {
                        AppSnackbar.show(context, "No groups created yet");
                      } else {
                        ref
                            .read(groupNotifierProvider.notifier)
                            .deleteAllGroups();
                        AppSnackbar.show(context, "All groups deleted");
                      }
                    },
                    child: Icon(Iconsax.trash,
                        color: dark
                            ? AppColors.warmRed
                            : AppColors.warmRed.withOpacity(0.5),
                        size: 24.sp),
                  ),
                ),
              )),
        ),
        if (groupNotifier.isNotEmpty)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
            child: Column(
              children: groupNotifier.map((group) {
                return Column(
                  children: [
                    GroupCard(
                      groupId: group.id,
                      groupIcon: group.groupIcon,
                      isPrivate: group.isPrivate,
                      groupName: group.groupName,
                      membersImages: const [noUser],
                      dateCreated: _formatDate(group.dateCreated),
                      isAdmin: true,
                      
                      dateJoined: '', color: group.color!,
                    ),
                    SizedBox(height: 20.h),
                  ],
                );
              }).toList(),
            ),
          ),
        SizedBox(height: 20.h)
      ]),
    );
  }
}
