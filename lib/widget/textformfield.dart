import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class Textformfield extends StatelessWidget {
  final Icon? icon;
  final String? hint;
  const Textformfield({super.key, this.icon, this.hint});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Row(children: [
      Container(
        width: 60.w,
        height: 60.h,
        decoration: BoxDecoration(
          color: dark ? AppColors.primaryDark : AppColors.primary,
          border: Border.all(
              color: dark ? AppColors.primary : AppColors.primaryDark),
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
        ),
        child: icon,
      ),
      Expanded(
          child: Container(
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  border: Border.all(
                      color: dark ? AppColors.greyDark : AppColors.greyLight),
                  borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10))),
              child: TextFormField(
                keyboardType: TextInputType.emailAddress,
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(16),
                    hintText: hint,
                    hintStyle: Theme.of(context)
                        .primaryTextTheme
                        .labelMedium
                        ?.copyWith(fontWeight: FontWeight.w400),
                    border: InputBorder.none),
              )))
    ]);
  }
}

class CustomTextField extends StatelessWidget {
  final String hint;
  final double? height;
  final double? width;
  final int? maxLines;
  final Color? borderColor;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  const CustomTextField(
      {super.key,
      required this.hint,
      this.height,
      this.maxLines,
      this.controller,
      this.borderColor,
      this.keyboardType,
      this.width});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container(
        height: height ?? 60.h,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(
                color: borderColor ??
                    (dark ? AppColors.greyDark : AppColors.greyLight)),
            borderRadius: BorderRadius.circular(
              10.r
            )),
        child: TextField(
          maxLines: maxLines ?? 1,
          keyboardType: TextInputType.text,
          textAlignVertical: TextAlignVertical.center,
          decoration: InputDecoration(
              contentPadding: const EdgeInsets.all(16),
              hintText: hint,
              hintStyle: Theme.of(context)
                  .primaryTextTheme
                  .labelMedium
                  ?.copyWith(fontWeight: FontWeight.w300),
              border: InputBorder.none),
        ));
  }
}
