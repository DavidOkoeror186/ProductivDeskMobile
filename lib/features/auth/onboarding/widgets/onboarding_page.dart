import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/widget/image_widgets.dart';

class OnboardingPage extends StatelessWidget {
  final String title;
  final String image;
  final String subTitle;
  const OnboardingPage(
      {super.key,
      required this.title,
      required this.subTitle,
      required this.image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          const SizedBox(height: 100),
          ImageWidgets(
              asset: image,
              width: MediaQuery.of(context).size.width * 0.8,
              height: MediaQuery.of(context).size.height * 0.4,
              fit: BoxFit.contain),
          const SizedBox(height: 100),
          Text(
            title,
            style: Theme.of(context)
                .primaryTextTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
          Text(
            subTitle,
            style: Theme.of(context).primaryTextTheme.titleMedium,
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
