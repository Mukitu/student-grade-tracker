import 'package:flutter/material.dart';

class AppThemes {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF5F5F0),
    primaryColor: const Color(0xFF2E5339),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF2E5339),
      secondary: Color(0xFFC9A227),
      surface: Color(0xFFFFFFFF),
      onPrimary: Color(0xFFFFFFFF),
      onSurface: Color(0xFF1A1A1A),
      error: Color(0xFFB3261E),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2E5339),
      foregroundColor: Color(0xFFFFFFFF),
    ),
    cardColor: const Color(0xFFFFFFFF),
    dividerColor: const Color(0xFFD0D0C8),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Color(0xFF1A1A1A)),
      titleMedium: TextStyle(color: Color(0xFF1A1A1A)),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Color(0xFFFFFFFF),
      border: OutlineInputBorder(),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFFFFFFFF),
      selectedItemColor: Color(0xFF2E5339),
      unselectedItemColor: Color(0xFF7A7A70),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF121212),
    primaryColor: const Color(0xFF7FB69E),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF7FB69E),
      secondary: Color(0xFFE0BB4E),
      surface: Color(0xFF1E1E1E),
      onPrimary: Color(0xFF000000),
      onSurface: Color(0xFFEDEDED),
      error: Color(0xFFCF6679),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E1E1E),
      foregroundColor: Color(0xFFEDEDED),
    ),
    cardColor: const Color(0xFF1E1E1E),
    dividerColor: const Color(0xFF3A3A3A),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Color(0xFFEDEDED)),
      titleMedium: TextStyle(color: Color(0xFFEDEDED)),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Color(0xFF1E1E1E),
      border: OutlineInputBorder(),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1E1E1E),
      selectedItemColor: Color(0xFF7FB69E),
      unselectedItemColor: Color(0xFF9E9E9E),
    ),
  );
}