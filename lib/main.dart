import 'package:flutter/material.dart';
import 'calculator/calculator_page.dart';
import 'calculator/theme/calculator_theme.dart';


void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator UI',
      debugShowCheckedModeBanner: false,
      theme: CalculatorTheme.dark(),
      home: const CalculatorPage(),
    );
  }
}
