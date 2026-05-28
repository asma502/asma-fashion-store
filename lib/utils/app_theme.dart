import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color navy     = Color(0xFF1A0A2E); // deep purple-black
  static const Color blue     = Color(0xFF6B2D8B); // rich purple
  static const Color blueMid  = Color(0xFF8B3DA8); // medium purple
  static const Color blueLight= Color(0xFFAB4DC8); // light purple
  static const Color gold     = Color(0xFFE91E8C); // hot pink / rose
  static const Color goldLight= Color(0xFFF06BAD); // light pink
  static const Color goldPale = Color(0xFFFCE4F3); // pale pink
  static const Color offWhite = Color(0xFFFDF8FC); // warm white
  static const Color grayLight= Color(0xFFF3EDF7); // lavender gray
  static const Color gray     = Color(0xFF9E9E9E);
  static const Color white    = Color(0xFFFFFFFF);
  static const Color danger   = Color(0xFFC0392B);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.blue,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: AppColors.offWhite,
    textTheme: GoogleFonts.montserratTextTheme(),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.navy,
      foregroundColor: AppColors.white,
      elevation: 0,
      titleTextStyle: GoogleFonts.montserrat(
        color: AppColors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 1,
      ),
      iconTheme: const IconThemeData(color: AppColors.white),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.navy,
      selectedItemColor: AppColors.gold,
      unselectedItemColor: AppColors.gray,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.montserrat(fontWeight: FontWeight.w700, letterSpacing: 1.5),
      ),
    ),
  );
}
