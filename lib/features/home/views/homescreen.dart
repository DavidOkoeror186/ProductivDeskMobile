import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:productiv_mobile/features/home/views/widgets/assigned_tasks.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/utils/constants.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  String formattedDate = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateDate();
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _updateDate();
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
  }

  void _updateDate() {
    final DateTime now = DateTime.now();
    final newFormattedDate = DateFormat("EEEE, MMM d, yyyy").format(now);
    if (mounted && newFormattedDate != formattedDate) {
      setState(() {
        formattedDate = newFormattedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
        body: SafeArea(
            child: Padding(
      padding: const EdgeInsets.only(left: 20, top: 20),
      child: ListView(children: [
        Text(
          formattedDate.isEmpty
              ? DateFormat('EEEE, MMM d, yyyy').format(DateTime.now())
              : formattedDate,
          style: Theme.of(context).primaryTextTheme.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(
          height: 45,
        ),
        Text(
          'Welcome, Zara',
          style: Theme.of(context)
              .primaryTextTheme
              .headlineMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text('Have a productive day!',
            style: Theme.of(context).primaryTextTheme.titleLarge),
        const SizedBox(height: 36),
        Text('Assigned to Me',
            style: Theme.of(context)
                .primaryTextTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold, fontSize: 20)),
        const SizedBox(height: 20),
        SizedBox(
          height: 200.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            children: [
              AssignedTasks(
                taskName: 'Edit WorkSheet',
                daysLeft: 12,
                bgImage: lightPattern1,
                onPressed: () {
                  Get.toNamed(AppRouter.assignedTaskInfo);
                },
              ),
              const SizedBox(width: 10),
              AssignedTasks(
                taskName: 'STEAM Kits Delivery',
                daysLeft: 9,
                bgImage: darkPattern2,
                onPressed: () {},
              ),
              const SizedBox(width: 10),
              AssignedTasks(
                taskName: 'Finalize Report',
                daysLeft: 9,
                bgImage: darkPattern1,
                onPressed: () {},
              ),
              const SizedBox(width: 10),
              AssignedTasks(
                taskName: 'Create Presentation',
                daysLeft: 9,
                bgImage: lightPattern2,
                onPressed: () {},
              ),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        Text('Created by Me',
            style: Theme.of(context)
                .primaryTextTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold, fontSize: 20)),
      ]),
    )));
  }
}
