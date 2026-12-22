import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/enums/app_theme.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class ThemeOverlay extends ConsumerWidget {
  final VoidCallback? onClose;
  const ThemeOverlay({super.key, required this.onClose});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final dark = HelperFunctions.isDarkMode(context);
    return Stack(
      children: [
        GestureDetector(
          onTap: onClose,
          child: AnimatedOpacity(
            opacity: 0.5,
            duration: const Duration(seconds: 1),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black,
            ),
          ),
        ),
        Center(
          child: Material(
            borderRadius: BorderRadius.circular(20.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              width: 300.w,
              height: 220.h,
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.backgroundDark.withValues(alpha: 0.3),
                        blurRadius: 5.r,
                        spreadRadius: 2.r,
                        offset: Offset(0, 4.h))
                  ],
                  borderRadius: BorderRadius.circular(30.r),
                  color: dark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight),
              child: Column(
                children: [
                  Text('Theme',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleLarge
                          ?.copyWith(
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary,
                          )),
                  RadioListTile(
                      activeColor:
                          dark ? AppColors.primaryDark : AppColors.primary,
                      title: Text('System',
                          style:
                              Theme.of(context).primaryTextTheme.titleMedium),
                      value: ThemeMode.system,
                      groupValue: themeMode,
                      onChanged: (_) {
                        ref
                            .read(themeModeProvider.notifier)
                            .setTheme(AppThemeMode.system);
                      }),
                  RadioListTile(
                      activeColor:
                          dark ? AppColors.primaryDark : AppColors.primary,
                      title: Text('Dark',
                          style:
                              Theme.of(context).primaryTextTheme.titleMedium),
                      value: ThemeMode.dark,
                      groupValue: themeMode,
                      onChanged: (_) {
                        ref
                            .read(themeModeProvider.notifier)
                            .setTheme(AppThemeMode.dark);
                      }),
                  RadioListTile(
                      activeColor:
                          dark ? AppColors.primaryDark : AppColors.primary,
                      title: Text('Light',
                          style:
                              Theme.of(context).primaryTextTheme.titleMedium),
                      value: ThemeMode.light,
                      groupValue: themeMode,
                      onChanged: (_) {
                        ref
                            .read(themeModeProvider.notifier)
                            .setTheme(AppThemeMode.light);
                      }),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
