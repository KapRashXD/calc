import 'package:calc/calculator/logic/calculator_input_validation_logic.dart';
import 'package:calc/calculator/logic/calculator_logic.dart';
import 'package:flutter/material.dart';
import 'widgets/calc_button.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String expression = '12×3+4';
  String result = '40';

  final logic = CalculatorLogic();
  final validation = CalculatorInputValidationLogic();

  void _tap(String value) {
    String mapped = value;
    if (value == '×') mapped = '*';
    if (value == '÷') mapped = '/';

    setState(() {
      if (value == 'AC') {
        expression = '';
        result = '0';
      } else if (value == 'DEL') {
        if (expression.isNotEmpty) expression = expression.substring(0, expression.length - 1);
      } else if (value == '=') {
        if (!validation.canCalculate(expression)) return;
        result = logic.calculate(expression).toString();
      } else {
        if (!validation.validate(expression, mapped)) return;
        expression += mapped;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    Color opBg = const Color(0xFF20283A);
    Color numBg = cs.surface;
    Color dangerBg = cs.error.withValues(alpha: 0.18);
    Color equalBg = cs.primary.withValues(alpha: 0.95);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cs.surface.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.06),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        expression.isEmpty ? ' ' : expression,
                        style: tt.titleLarge,
                        textAlign: TextAlign.right,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        result,
                        style: tt.displaySmall?.copyWith(color: Colors.white),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cs.surface.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
                ),
                child: Column(
                  children: [
                    _row([
                      _btn('AC', bg: dangerBg, flex: 2, fg: cs.error),
                      _btn('DEL', bg: dangerBg, fg: cs.error),
                      _btn('÷', bg: opBg),
                    ]),
                    const SizedBox(height: 10),
                    _row([
                      _btn('7', bg: numBg),
                      _btn('8', bg: numBg),
                      _btn('9', bg: numBg),
                      _btn('×', bg: opBg),
                    ]),
                    const SizedBox(height: 10),
                    _row([
                      _btn('4', bg: numBg),
                      _btn('5', bg: numBg),
                      _btn('6', bg: numBg),
                      _btn('-', bg: opBg),
                    ]),
                    const SizedBox(height: 10),
                    _row([
                      _btn('1', bg: numBg),
                      _btn('2', bg: numBg),
                      _btn('3', bg: numBg),
                      _btn('+', bg: opBg),
                    ]),
                    const SizedBox(height: 10),
                    _row([
                      _btn('0', bg: numBg, flex: 2),
                      _btn('.', bg: numBg),
                      _btn('=', bg: equalBg, fg: Colors.black),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(List<Widget> children) => Row(
    children: children
        .expand((w) => [w, const SizedBox(width: 10)])
        .toList()
      ..removeLast(),
  );

  Widget _btn(String label, {Color? bg, Color? fg, int flex = 1}) {
    return CalcButton(
      label: label,
      flex: flex,
      background: bg,
      foreground: fg,
      onPressed: () => _tap(label),
    );
  }
}