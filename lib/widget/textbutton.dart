import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class AppTextButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final double minTouchTargetSize;
  final bool isDisabled;
  final Color? darkColor;
  final Color? lightColor;

  const AppTextButton(
      {super.key,
      required this.title,
      this.onPressed,
      this.minTouchTargetSize = 30,
      this.isDisabled = false,
      this.darkColor,
      this.lightColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = HelperFunctions.isDarkMode(context);
    return ConstrainedBox(
        constraints: BoxConstraints(
            minHeight: minTouchTargetSize, minWidth: minTouchTargetSize),
        child: Padding(
          padding: EdgeInsets.zero,
          child: MergeSemantics(
            child: Semantics(
              button: true,
              enabled: !isDisabled,
              child: InkWell(
                onTap: isDisabled ? null : onPressed,
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Text(
                      title,
                      style: theme.primaryTextTheme.labelLarge?.copyWith(
                          color: isDisabled
                              ? theme.disabledColor
                              : dark
                                  ? darkColor
                                  : lightColor,),
                    )),
              ),
            ),
          ),
        ));
  }
}
