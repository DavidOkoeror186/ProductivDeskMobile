import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/features/group/group_card.dart';
import 'package:productiv_mobile/provider/group_notifier.dart';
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
    final navController = Get.put(NavbarController());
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
        // if (groupNotifier.isNotEmpty)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
          child: Column(
            children: groupNotifier.map((group) {
              return Column(
                children: [
                  GroupCard(
                      isPrivate: group.isPrivate,
                      groupName: group.groupName,
                      membersImages: membersImages,
                      dateCreated: _formatDate(group.dateCreated),
                      isAdmin: true, dateJoined: '',),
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
