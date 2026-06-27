import 'package:flutter/material.dart';
import 'package:taskflow_pro/themes/app_colors.dart';

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: const Color(0xFF121212),
  fontFamily: 'Poppins',
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1F1F1F),
    elevation: 0,
    iconTheme: IconThemeData(color: AppColors.background),
    titleTextStyle: TextStyle(
      color: AppColors.background,
      fontSize: 20,
      fontWeight: FontWeight.w600,
      fontFamily: 'Poppins',
    ),
  ),
  cardTheme: CardThemeData(
    color: const Color(0xFF1F1F1F),
    elevation: 4,
    shadowColor: Colors.black.withAlpha(128),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.darkGrey),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.darkGrey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.primary),
    ),
    labelStyle: const TextStyle(color: AppColors.secondaryText),
    hintStyle: const TextStyle(color: AppColors.secondaryText),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        fontFamily: 'Poppins',
      ),
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.background,
    shape: CircleBorder(),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF1F1F1F),
    selectedItemColor: AppColors.primary,
    unselectedItemColor: AppColors.secondaryText,
    type: BottomNavigationBarType.fixed,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
    unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(
        color: AppColors.background,
        fontWeight: FontWeight.bold,
        fontSize: 32),
    displayMedium: TextStyle(
        color: AppColors.background,
        fontWeight: FontWeight.bold,
        fontSize: 28),
    displaySmall: TextStyle(
        color: AppColors.background,
        fontWeight: FontWeight.bold,
        fontSize: 24),
    headlineMedium: TextStyle(
        color: AppColors.background,
        fontWeight: FontWeight.w600,
        fontSize: 20),
    headlineSmall: TextStyle(
        color: AppColors.background,
        fontWeight: FontWeight.w600,
        fontSize: 18),
    titleLarge: TextStyle(
        color: AppColors.background,
        fontWeight: FontWeight.w600,
        fontSize: 16),
    bodyLarge: TextStyle(
        color: AppColors.background,
        fontWeight: FontWeight.normal,
        fontSize: 16),
    bodyMedium: TextStyle(
        color: AppColors.background,
        fontWeight: FontWeight.normal,
        fontSize: 14),
    labelLarge: TextStyle(
        color: AppColors.background,
        fontWeight: FontWeight.w600,
        fontSize: 16),
  ),
  colorScheme: const ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.secondaryBackground,
    surface: Color(0xFF121212),
    onPrimary: AppColors.background,
    onSecondary: AppColors.background,
    onSurface: AppColors.background,
    error: AppColors.error,
    onError: AppColors.background,
  ),
);
