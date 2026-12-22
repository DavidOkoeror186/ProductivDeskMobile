import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  final bool sIconPresent;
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
      this.sIconPresent = false,
      required this.controller,
      this.keyboardType,
      this.validate,
      this.fieldType,
      this.validator,
      this.width1});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container(
        width: double.infinity,
        height: 55.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          // border: Border.all(color: Colors.red, width: 2)
        ),
        child: Container(
            height: double.infinity,
            decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(
                    width: 2.w,
                    color: dark
                        ? AppColors.greyDark.withValues(alpha: 0.4)
                        : AppColors.greyLight.withValues(alpha: 0.4)),
                borderRadius: BorderRadius.all(
                  Radius.circular(20.r),
                )),
            child: TextFormField(
              obscureText: obscureText,
              keyboardType: keyboardType ?? TextInputType.text,
              controller: controller,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                suffixIcon: sIconPresent
                    ? Material(
                        color: dark
                            ? AppColors.checkboxGreen
                            : AppColors.backgroundLight,
                        borderRadius: BorderRadius.circular(20.r),
                        child: Ink(
                          width: 10.w,
                          height: 20.h,
                          child: InkWell(
                              onTap: onIconPressed,
                              borderRadius: BorderRadius.circular(20.r),
                              splashColor: dark
                                  ? AppColors.greyDark.withValues(alpha: 0.5)
                                  : AppColors.greyLight.withValues(alpha: 0.5),
                              splashFactory: InkRipple.splashFactory,
                              child: sIcon),
                        ),
                      )
                    : SizedBox(
                      width: 1.w,
                      height: 1.h,
                    ),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                hintText: hint,
                hintStyle: Theme.of(context)
                    .primaryTextTheme
                    .titleMedium
                    ?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: dark
                            ? AppColors.greyDark.withValues(alpha: 0.9)
                            : AppColors.greyLight.withValues(alpha: 0.9)),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                isDense: true,
              ),
            )));
  }
}

class CustomTextField extends StatelessWidget {
  final String hint;
  final BorderRadius? borderRadius;
  final bool? enabled;
  final double? height;
  final double? width;
  final int? maxLines;
  final Color? borderColor;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormatters;
  final Icon? prefixIcon;
  final bool iconPresent;
  final Color? color;
  final FocusNode? focusNode;
  final VoidCallback? iconPressed;
  final Function(String)? onChanged;

  const CustomTextField(
      {super.key,
      required this.hint,
      this.enabled,
      this.height,
      this.maxLines,
      this.inputFormatters,
      this.controller,
      this.borderColor,
      this.keyboardType,
      this.width,
      this.borderRadius,
      this.onChanged,
      this.iconPressed,
      this.prefixIcon,
      this.focusNode,
      this.iconPresent = false,
      this.color});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container(
        height: height ?? 60.h,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
            color: color ?? Colors.transparent,
            border: Border.all(
                color: borderColor ??
                    (dark
                        ? AppColors.backgroundLight.withValues(alpha: 0.3)
                        : AppColors.backgroundDark.withValues(alpha: 0.3))),
            borderRadius: borderRadius ?? BorderRadius.circular(30.r)),
        child: TextField(
          inputFormatters: inputFormatters,
          focusNode: focusNode,
          onChanged: onChanged,
          controller: controller,
          maxLines: maxLines ?? 1,
          keyboardType: TextInputType.text,
          textAlignVertical: TextAlignVertical.center,
          decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              prefixIcon: iconPresent
                  ? Material(
                      borderRadius: BorderRadius.circular(50.r),
                      color: Colors.transparent,
                      child: Ink(
                        width: 30.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          borderRadius:
                              borderRadius ?? BorderRadius.circular(50.r),
                          color: Colors.transparent,
                        ),
                        child: InkWell(
                          radius: 20.r,
                          onTap: iconPressed ?? () {},
                          splashColor: dark
                              ? AppColors.greyDark.withValues(alpha: 0.5)
                              : AppColors.greyLight.withValues(alpha: 0.5),
                          splashFactory: InkRipple.splashFactory,
                          child: prefixIcon,
                        ),
                      ),
                    )
                  : Container(
                      width: 1.w,
                    ),
              hintText: hint,
              hintStyle: Theme.of(context)
                  .primaryTextTheme
                  .titleMedium
                  ?.copyWith(
                      color: dark
                          ? AppColors.backgroundLight.withValues(alpha: 0.5)
                          : AppColors.backgroundDark.withValues(alpha: 0.5)),
              border: InputBorder.none),
        ));
  }
}
