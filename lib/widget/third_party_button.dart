import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/image_widgets.dart';

class ThirdPartyButton extends StatelessWidget {
  final String asset;
  const ThirdPartyButton({super.key, required this.asset});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return InkWell(
      onTap: (){},
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 60.w,
        height: 60.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: dark? AppColors.greyDark :AppColors.greyLight)),
        
              child: Center(child: ImageWidgets(asset: asset,width: 40.w, height: 40.h,),),
        ),
      
    );
  }
}
