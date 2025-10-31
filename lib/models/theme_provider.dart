import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  ThemeData get themeData {
    return _isDarkMode ? _darkTheme : _lightTheme;
  }

  static const Color violet = Color(0xFF8b5cf6);
  static const Color cyan = Color(0xFF06b6d4);
  static const Color deepNavy = Color(0xFF0b1e6b);
  static const Color softWhite = Color(0xFFF8F9FA);
  static const Color softGray = Color(0xFF6C757D);

  static final ThemeData _lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: violet,
    scaffoldBackgroundColor: softWhite,
    colorScheme: ColorScheme.fromSeed(
      seedColor: violet,
      brightness: Brightness.light,
      secondary: cyan,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        color: deepNavy,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w500,
        color: deepNavy,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w500,
        color: softGray,
      ),
    ),
    cupertinoOverrideTheme: const CupertinoThemeData(
      primaryColor: violet,
    ),
  );

  static final ThemeData _darkTheme = ThemeData(
    useMaterial3: true,
    primaryColor: violet,
    scaffoldBackgroundColor: deepNavy,
    colorScheme: ColorScheme.fromSeed(
      seedColor: violet,
      brightness: Brightness.dark,
      secondary: cyan,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        color: softWhite,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w500,
        color: softWhite,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w500,
        color: softGray,
      ),
    ),
    cupertinoOverrideTheme: const CupertinoThemeData(
      primaryColor: violet,
      brightness: Brightness.dark,
    ),
  );
}
