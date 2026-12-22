import 'package:flutter/material.dart';

class AppColors {
  // === Design tokens (refurbished design, Dec 2026) ===
  static const Color ink = Color(0xFF102A29); // primary text, light
  static const Color inkDark = Color(0xFFF1F5F5); // primary text, dark
  static const Color muted = Color(0xFF5A6B6A); // secondary text, light
  static const Color mutedDark = Color(0xFFA9B5B4);
  static const Color hint = Color(0xFF657574); // icons / placeholders, light
  static const Color hintDark = Color(0xFF8C9998);
  static const Color border = Color(0xFFE3E9E9);
  static const Color borderDark = Color(0xFF2E3434);
  static const Color button = Color(0xFF19807B); // filled buttons (both modes)
  static const Color link = Color(0xFF1A7F7B);
  static const Color linkDark = Color(0xFF4DCFCB);
  static const Color tealLight = Color(0xFF4DCFCB);
  static const Color tealDeep = Color(0xFF278B88);
  static const Color tintLight = Color(0xFFE4F4F3); // soft teal panels
  static const Color chipLight = Color(0xFFEEF3F3);
  static const Color chipDark = Color(0xFF252A2A);
  static const Color danger = Color(0xFFB91C1C);
  static const Color success = Color(0xFF047857);

  // // === Brand Colors ===
  // static const Color primaryDark = Color(0xFF24C68C); // Vibrant Green (Checkmark)
  // static const Color primary= Color(0xFF19875E); // Deep green
  // static const Color secondary =Color(0xFF003399);
  static const Color primary= Color(0xFF24A19C); //
  static const Color primaryDark = Color(0XFF238783);
  static const Color secondary =Color(0XFFFFFFFF);
  static const Color secondaryDark = Color(0xFFF5F5F5); // softer yellow for dark mode // Yellow-Gold (new secondary)
  static const Color accent = Color(0xFF3FE9A3); // Light green variant

  // === Backgrounds ===
  //static const Color backgroundLight = Color(0xFFE9E1D3); // White
  static const Color backgroundLight = Color(0xFFF6F8F8);
  static const Color backgroundDark = Color(0xFF121414);
  // static const Color backgroundLight = Color(0XFFE5E5E5); // White
  // static const Color backgroundDark = Color(0xFF1B1A17); // Dark gray/black

  // === Surfaces (Cards, Sheets) ===
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1C2020);
  
  //priority Colors
  static const Color criticalLight = Color(0xFFDC2626); // Red-600
  static const Color highLight = Color(0xFFF97316);    // Orange-500
  static const Color mediumLight = Color(0xFFEAB308);  // Yellow-500
  static const Color lowLight = Color(0xFF10B981);     // Green-500
  
  // Dark Mode Colors (on #121212 background)
  static const Color criticalDark = Color(0xFFEF4444); // Red-500 (brighter for dark mode)
  static const Color highDark = Color(0xFFFB923C);     // Orange-400
  static const Color mediumDark = Color(0xFFFACC15);   // Yellow-400
  static const Color lowDark = Color(0xFF34D399);     
  // === Text Colors ===
  static const Color textPrimaryLight = Color(0xFF000000);
  static const Color textSecondaryLight = Color(0xFF4F4F4F);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB0B0B0);

  // === Dividers & Borders ===
  static const Color divider = Color(0xFFE0E0E0);
  static const Color dividerDark = Color(0xFF2C2C2C);

  // === Component Specific ===
  static const Color checkboxGreen = Color(0xFF24C68C); // Match brand green

  // === Feedback Colors ===
  static const Color error = Color(0xFFEF5350);   // Red
  static const Color successLight = Color(0xFF4CAF50);
  static const Color successDark = Color(0xFF81C784); // Green
  static const Color warning = Color(0xFFFFC107); // Yellow (also used for secondary)

  // === Optional Extra ===
  static const Color info = Color(0xFF2196F3);
  static const Color warmRed = Color(0xFFD63C3C);
  static const Color lightRed = Color(0xFFFF6B6B);
  
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color greyLight = Color(0xFF6E6658); // Blue for info states (if needed)
  static const Color greyDark = Color(0xFF7C766A); // Blue for info states (if needed)

 /// Light Mode (slightly darker)
// Light Mode (Darkened for better contrast with backgroundLight)
// Task Colors – Light Mode
static const Color taskNeutralDark   = Color(0xFF9E9E9E); // neutral/uncategorized
static const Color taskBlueDark      = Color(0xFF1E88E5); // default / work
static const Color taskGreenDark     = Color(0xFF43A047); // completed / success
static const Color taskOrangeDark    = Color(0xFFFB8C00); // warning / upcoming
static const Color taskRedDark       = Color(0xFFE53935); // urgent / overdue
static const Color taskPurpleDark    = Color(0xFF8E24AA); // creative
static const Color taskTealDark      = Color(0xFF00897B); // focus / productivity
static const Color taskIndigoDark    = Color(0xFF3949AB); // personal / deep work
static const Color taskPinkDark      = Color(0xFFD81B60); // personal / emotion


// Dark Mode (unchanged)
// Task Colors – Dark Mode
static const Color taskNeutralLight   = Color(0xFFBDBDBD);
static const Color taskBlueLight      = Color(0xFF64B5F6);
static const Color taskGreenLight     = Color(0xFF81C784);
static const Color taskOrangeLight    = Color(0xFFFFB74D);
static const Color taskRedLight       = Color(0xFFEF5350);
static const Color taskPurpleLight    = Color(0xFFBA68C8);
static const Color taskTealLight      = Color(0xFF4DB6AC);
static const Color taskIndigoLight    = Color(0xFF7986CB);
static const Color taskPinkLight      = Color(0xFFF06292);


// Group 
static const privateGroupLight = Color(0xFF1E6F6B);
static const privateGroupDark = Color(0xFF103A38);
static const publicGroupLight = Color(0xFF4DCFCB);
static const publicGroupDark = Color(0xFF278B88);
}