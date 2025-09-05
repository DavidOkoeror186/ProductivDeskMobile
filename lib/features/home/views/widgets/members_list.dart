import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class MembersList extends StatelessWidget {
  final List<String> membersImages;
  final int maxVisible;
  final Color? color;

  const MembersList(
      {super.key, required this.membersImages, required this.maxVisible, this.color});

  @override
  Widget build(BuildContext context) {
    final int extraCount = membersImages.length - maxVisible;
    final dark = HelperFunctions.isDarkMode(context);
    return SizedBox(
      height: 40.h,
      child: Stack(
        children: List.generate((membersImages.length > maxVisible) ? maxVisible : membersImages.length, (index){
          if(index == maxVisible-1 && extraCount >0){
            return Positioned(
              left :  index*25,
              child: Container(
              width: 40.w,
              height: 40.h,
              decoration:const  BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.backgroundDark, 
              ),
              child: Center(
               child:  Text("$extraCount+", style: Theme.of(context).primaryTextTheme.titleSmall?.copyWith(color: AppColors.backgroundLight)),
              ),
            ));
          }
          return Positioned(
             left :  index*25,
              child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: color ?? (dark ? AppColors.backgroundDark : AppColors.backgroundLight))
              ),
              child: const CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage(noUser),
              )
            )
          );
        })
      ));
  }
}
