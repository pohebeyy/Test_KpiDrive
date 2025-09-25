import 'package:flutter/material.dart';


class KPIColors {
  static const Color primaryBlue = Color(0xFF2B5CE6);
  static const Color lightBlue = Color(0xFF4A90E2);
  static const Color darkBlue = Color(0xFF1B4AD1);
  static const Color accentOrange = Color(0xFFFF6B35);
  static const Color lightGray = Color(0xFFF8F9FA);
  static const Color mediumGray = Color(0xFFE9ECEF);
  static const Color darkGray = Color(0xFF6C757D);
  static const Color textDark = Color(0xFF212529);
  static const Color successGreen = Color(0xFF28A745);
  static const Color warningYellow = Color(0xFFFFC107);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCard = Color(0xFF2D2D2D);
  static const Color darkText = Color(0xFFE0E0E0);
  static const Color darkBorder = Color(0xFF3D3D3D);
}

final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: KPIColors.primaryBlue,
  colorScheme: ColorScheme.light(
    primary: KPIColors.primaryBlue,
    secondary: KPIColors.accentOrange,
    surface: Colors.white,
    background: KPIColors.lightGray,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: KPIColors.textDark,
    onBackground: KPIColors.textDark,
  ),
  scaffoldBackgroundColor: KPIColors.lightGray,
  cardColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: KPIColors.primaryBlue,
    foregroundColor: Colors.white,
    elevation: 2,
    centerTitle: true,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: KPIColors.primaryBlue,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
  ),
  cardTheme: CardThemeData(  
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    color: Colors.white,
  ),
  textTheme: TextTheme(
    headlineLarge: TextStyle(
      color: KPIColors.textDark,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: TextStyle(
      color: KPIColors.textDark,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(
      color: KPIColors.textDark,
      fontSize: 16,
    ),
    bodyMedium: TextStyle(
      color: KPIColors.darkGray,
      fontSize: 14,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: KPIColors.mediumGray),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: KPIColors.primaryBlue, width: 2),
    ),
    contentPadding: EdgeInsets.all(16),
  ),
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: KPIColors.lightBlue,
  colorScheme: ColorScheme.dark(
    primary: KPIColors.lightBlue,
    secondary: KPIColors.accentOrange,
    surface: KPIColors.darkCard,
    background: KPIColors.darkBackground,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: KPIColors.darkText,
    onBackground: KPIColors.darkText,
  ),
  scaffoldBackgroundColor: KPIColors.darkBackground,
  cardColor: KPIColors.darkCard,
  appBarTheme: AppBarTheme(
    backgroundColor: KPIColors.darkSurface,
    foregroundColor: KPIColors.darkText,
    elevation: 2,
    centerTitle: true,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: KPIColors.lightBlue,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
  ),
  cardTheme: CardThemeData(  
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    color: KPIColors.darkCard,
  ),
  textTheme: TextTheme(
    headlineLarge: TextStyle(
      color: KPIColors.darkText,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: TextStyle(
      color: KPIColors.darkText,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(
      color: KPIColors.darkText,
      fontSize: 16,
    ),
    bodyMedium: TextStyle(
      color: KPIColors.darkText.withOpacity(0.7),
      fontSize: 14,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: KPIColors.darkBorder),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: KPIColors.lightBlue, width: 2),
    ),
    contentPadding: EdgeInsets.all(16),
    fillColor: KPIColors.darkSurface,
    filled: true,
  ),
);
