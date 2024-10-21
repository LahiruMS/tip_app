import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tipapp/config/themes/colors.dart';

extension CustomStyles on TextTheme {
  TextStyle get bodyLargeSecondary => bodyLarge!.copyWith(color: AppColors.grayDark);
  TextStyle get bodyMediumPlaceholder => bodyMedium!.copyWith(color: AppColors.grayMedium);
}

TextTheme lightTextTheme = GoogleFonts.poppinsTextTheme(const TextTheme(
  headlineLarge: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600),
  headlineMedium: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
  headlineSmall: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600),
  titleLarge: TextStyle(fontSize: 17.0, fontWeight: FontWeight.w600),
  titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
  titleSmall: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600),
  bodyLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
  bodyMedium: TextStyle(fontSize: 13.0, fontWeight: FontWeight.w500),
  bodySmall: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500),
  labelLarge: TextStyle(fontSize: 11.0, fontWeight: FontWeight.w400),
  labelMedium: TextStyle(fontSize: 10.0, fontWeight: FontWeight.w400),
  labelSmall: TextStyle(fontSize: 9.0, fontWeight: FontWeight.w400),
));

TextTheme darkTextTheme = GoogleFonts.poppinsTextTheme(); // No dark theme yet. Extend as needed.
