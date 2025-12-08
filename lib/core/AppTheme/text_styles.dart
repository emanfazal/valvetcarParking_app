import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Heading 1
  static TextStyle heading1 = GoogleFonts.sora(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
  );

  // Heading 2
  static TextStyle heading2 = GoogleFonts.sora(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  // Body text
  static TextStyle body = GoogleFonts.sora(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
  );

  // Medium body
  static TextStyle bodyMedium = GoogleFonts.sora(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: AppColors.textDark,
  );
  static TextStyle bodyMediumBold = GoogleFonts.sora(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  // Subtitle
  static TextStyle subtitle = GoogleFonts.sora(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textLight,
  );  static TextStyle blacktitle28 = GoogleFonts.sora(

    fontSize:18 ,
    fontWeight: FontWeight.bold,
  );

  // Buttons
  static TextStyle button = GoogleFonts.sora(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );
  static TextStyle hintTextStyle = GoogleFonts.sora(
    fontWeight: FontWeight.w600,
    color: Color(0xFFE1E1E1),
    fontSize: 14,
  );
  static TextStyle text14black = GoogleFonts.sora(
    fontWeight: FontWeight.w600,
    color: Colors.black,
    fontSize: 14,
  );

}
