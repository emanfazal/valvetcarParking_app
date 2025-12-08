import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    textTheme: GoogleFonts.soraTextTheme(),

    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.primary.withOpacity(0.8),
      onSecondary: Colors.white,
      background: AppColors.background,
      onBackground: AppColors.textDark,
      surface: Colors.white,
      onSurface: AppColors.textDark,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.primary,
      elevation: 0,
      titleTextStyle: GoogleFonts.sora(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        textStyle: GoogleFonts.sora(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),

    // ✅ Date picker theme
    datePickerTheme: DatePickerThemeData(
      backgroundColor: AppColors.background,
      headerBackgroundColor:AppColors.primary,
      headerForegroundColor:Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      dayOverlayColor: WidgetStateProperty.all(AppColors.primary.withOpacity(0.1)),
      dayForegroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
            ? Colors.white
            : AppColors.textDark,
      ),
      dayBackgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
            ? AppColors.primary
            : Colors.transparent,
      ),
      todayForegroundColor: WidgetStateProperty.all(AppColors.primary),
      todayBackgroundColor:
      WidgetStateProperty.all(AppColors.primary.withOpacity(0.2)),
    ),

    // ✅ Time picker theme
    timePickerTheme: TimePickerThemeData(
      backgroundColor: AppColors.background,
      hourMinuteColor: AppColors.primary.withOpacity(0.1),
      hourMinuteTextColor: AppColors.textDark,
      dialHandColor: AppColors.primary,
      dialBackgroundColor: AppColors.primary.withOpacity(0.1),
      entryModeIconColor: AppColors.primary,
      helpTextStyle: GoogleFonts.sora(
        color: AppColors.primary,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      // ✅ AM/PM button colors
      dayPeriodColor: AppColors.primary.withOpacity(0.1),

      dayPeriodBorderSide: const BorderSide(color: Colors.transparent),
      dayPeriodShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}
