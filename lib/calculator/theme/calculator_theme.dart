import 'package:flutter/material.dart';

class CalculatorTheme{
  static ThemeData dark(){
    const bg = Color(0xFF0F1115);
    const panel = Color(0xFF161A22);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(
        surface: panel,
        primary: Color(0xFF4CC2FF),
        secondary: Color(0xFFB8C0CC),
        error: Color(0xFFFF5C5C)
      ),
      textTheme: const TextTheme(
        displaySmall: TextStyle(
          fontSize: 44,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5
        ),
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          color: Color(0xFFB8C0CC),
        )
      )
    );
  }
}