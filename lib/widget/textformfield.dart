import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/enums/text_field_type.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class Textformfield extends StatelessWidget {
  final TextFieldType? fieldType;
  final TextEditingController controller;
  final bool passwordField;
  final TextInputType? keyboardType;
  final Icon? icon;
  final String? hint;
  final double? width1;
  final bool obscureText;
  final bool? validate;
  final Icon? sIcon;
  final VoidCallback? onIconPressed;
  final String? Function(String? value)? validator;
  const Textformfield(
      {super.key,
      this.passwordField = false,
      this.onIconPressed,
      this.obscureText = false,
      this.sIcon,
      this.icon,
      this.hint,
      required this.controller,
      this.keyboardType,
      this.validate,
      this.fieldType,
      this.validator,  this.width1});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container( 
      width: double.infinity,
      height: 60.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        // border: Border.all(color: Colors.red, width: 2)
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
        Container(
          width: width1 ?? 60.w,
          height: double.infinity,
          decoration: BoxDecoration(
            color: dark ? AppColors.primaryDark : AppColors.primary,
            border: Border.all(
                color: dark ? AppColors.primaryDark : AppColors.primary, width: 2),
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
          ),
          child: Center(child: icon),
        ),
        Expanded(
            child: Container(
              height: double.infinity,
                            decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border(
                      top: BorderSide(
                          color: dark ? AppColors.greyDark : AppColors.greyLight),
                      right: BorderSide(
                          color: dark ? AppColors.greyDark : AppColors.greyLight),
                      bottom: BorderSide(
                          color: dark ? AppColors.greyDark : AppColors.greyLight),
                    ),
                    borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(10),
                        bottomRight: Radius.circular(10))),
                child: TextFormField(
                  obscureText: obscureText,
                  keyboardType: keyboardType ?? TextInputType.text,
                  controller: controller,
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                      suffixIcon: Material(
                        color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
                        borderRadius: BorderRadius.circular(10.r),
                        child: Ink(
                          width: 20.w,
                          height: 20.h,
                         
                          child: InkWell(
                            onTap: onIconPressed,
                            borderRadius: BorderRadius.circular(10.r),
                            splashColor: dark
                                ? AppColors.greyDark.withOpacity(0.5)
                                : AppColors.greyLight.withOpacity(0.5),
                            splashFactory: InkRipple.splashFactory,
                            child: Container(
                              width: 48.w,
                              height: 48.h,
                              alignment: Alignment.center,
                              child: sIcon,
                            ),
                          ),
                        ),
                      ),
                      contentPadding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 0),
                      hintText: hint,
                      hintStyle: Theme.of(context)
                          .primaryTextTheme 
                          .labelMedium
                          ?.copyWith(fontWeight: FontWeight.w400),
                      border: InputBorder.none,
                       
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  isDense: true, ),
                )))
      ]),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String hint;
  final BorderRadius? borderRadius;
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
      this.width, 
      this.borderRadius});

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
            borderRadius: borderRadius ?? BorderRadius.circular(10.r)),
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
