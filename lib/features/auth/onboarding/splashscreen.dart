import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/image_widgets.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

 

  @override 
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return SafeArea(
        child: Stack(
      children: [
        Scaffold(
          body: Center(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ImageWidgets(
                  asset: dark ? darkCheck : lightCheck,
                  width: 50.w,
                  height: 50.h),
              ImageWidgets(
                asset: dark ? darkDesk : lightDesk,
                width: 100.w,
                height: 50.h,
              )
            ],
          )),
        ),
      ],
    ));
  }
}
