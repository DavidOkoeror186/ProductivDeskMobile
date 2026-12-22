import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

/// Light and dark themes from the refurbished design: Poppins, teal brand,
/// 14px-radius outlined inputs, 16px-radius filled buttons.
class AppTheme {
  static ThemeData get lightTheme => _build(Brightness.light);
  static ThemeData get darkTheme => _build(Brightness.dark);

  static const fontFamily = 'Poppins';

  static ThemeData _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final ink = dark ? AppColors.inkDark : AppColors.ink;
    final muted = dark ? AppColors.mutedDark : AppColors.muted;
    final hint = dark ? AppColors.hintDark : AppColors.hint;
    final border = dark ? AppColors.borderDark : AppColors.border;
    final surface = dark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final background = dark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final link = dark ? AppColors.linkDark : AppColors.link;

    final scheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.button,
      onPrimary: Colors.white,
      secondary: AppColors.primary,
      onSecondary: Colors.white,
      tertiary: link,
      onTertiary: Colors.white,
      error: dark ? AppColors.criticalDark : AppColors.danger,
      onError: Colors.white,
      surface: surface,
      onSurface: ink,
      onSurfaceVariant: muted,
      outline: border,
      outlineVariant: border,
      surfaceContainerHighest: dark ? AppColors.chipDark : AppColors.chipLight,
    );

    final text = _textTheme(ink);
    final radius14 = BorderRadius.circular(14);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: fontFamily,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      disabledColor: ink.withValues(alpha: 0.38),
      dividerColor: border,
      textTheme: text,
      primaryTextTheme: text,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: background,
        foregroundColor: ink,
        centerTitle: false,
        titleTextStyle: TextStyle(
            fontFamily: fontFamily, color: ink, fontSize: 20, fontWeight: FontWeight.w600),
        iconTheme: IconThemeData(color: ink, size: 22),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: TextStyle(fontFamily: fontFamily, color: hint, fontSize: 15),
        prefixIconColor: WidgetStateColor.resolveWith(
            (s) => s.contains(WidgetState.focused) ? link : hint),
        suffixIconColor: hint,
        errorStyle: const TextStyle(fontFamily: fontFamily, fontSize: 12),
        errorMaxLines: 2,
        border: OutlineInputBorder(borderRadius: radius14, borderSide: BorderSide(color: border, width: 1.5)),
        enabledBorder: OutlineInputBorder(borderRadius: radius14, borderSide: BorderSide(color: border, width: 1.5)),
        focusedBorder: OutlineInputBorder(
            borderRadius: radius14, borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
        errorBorder: OutlineInputBorder(borderRadius: radius14, borderSide: BorderSide(color: scheme.error, width: 1.5)),
        focusedErrorBorder:
            OutlineInputBorder(borderRadius: radius14, borderSide: BorderSide(color: scheme.error, width: 1.5)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.button,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.button.withValues(alpha: 0.5),
          disabledForegroundColor: Colors.white,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontFamily: fontFamily, fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink,
          backgroundColor: surface,
          minimumSize: const Size.fromHeight(50),
          side: BorderSide(color: border, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: radius14),
          textStyle: const TextStyle(fontFamily: fontFamily, fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: link,
          textStyle: const TextStyle(fontFamily: fontFamily, fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: AppColors.primary),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: dark ? AppColors.chipDark : AppColors.ink,
        contentTextStyle: const TextStyle(fontFamily: fontFamily, color: Colors.white, fontSize: 14),
        shape: RoundedRectangleBorder(borderRadius: radius14),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }

  static TextStyle _s(Color c, double size, FontWeight w, double height) => TextStyle(
      fontFamily: fontFamily, color: c, fontSize: size.sp, fontWeight: w, height: height);

  static TextTheme _textTheme(Color c) => TextTheme(
        displayLarge: _s(c, 57, FontWeight.w400, 1.12),
        displayMedium: _s(c, 45, FontWeight.w400, 1.2),
        displaySmall: _s(c, 36, FontWeight.w400, 1.22),
        headlineLarge: _s(c, 32, FontWeight.w600, 1.25),
        headlineMedium: _s(c, 28, FontWeight.w600, 1.25),
        headlineSmall: _s(c, 24, FontWeight.w600, 1.33),
        titleLarge: _s(c, 22, FontWeight.w600, 1.27),
        titleMedium: _s(c, 16, FontWeight.w500, 1.5),
        titleSmall: _s(c, 14, FontWeight.w500, 1.42),
        labelLarge: _s(c, 14, FontWeight.w500, 1.42),
        labelMedium: _s(c, 12, FontWeight.w500, 1.33),
        labelSmall: _s(c, 11, FontWeight.w500, 1.45),
        bodyLarge: _s(c, 16, FontWeight.w400, 1.5),
        bodyMedium: _s(c, 14, FontWeight.w400, 1.42),
        bodySmall: _s(c, 12, FontWeight.w400, 1.33),
      );
}
