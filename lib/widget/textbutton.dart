import 'package:flutter/material.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class AppTextButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final double minTouchTargetSize;
  final bool isDisabled;

  const AppTextButton(
      {super.key,
      required this.title,
      this.onPressed,
      this.minTouchTargetSize = 48,
      this.isDisabled = false});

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
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(title,
                      style: theme.primaryTextTheme.titleMedium?.copyWith(
                          color: isDisabled
                              ? theme.disabledColor
                              : dark
                                  ? AppColors.secondaryDark
                                  : AppColors.secondary),
                )),
          ),
        ),
      ),
    )
    );
  }
}
