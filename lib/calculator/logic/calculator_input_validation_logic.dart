import 'calculator_logic.dart';

class CalculatorInputValidationLogic {
  final calcLogic = CalculatorLogic();

  bool validate(String expression, String newChar) {
    final bool lastIsOperator = expression.isNotEmpty && calcLogic.isOperator(expression[expression.length - 1]);
    final bool lastIsDot = expression.isNotEmpty && expression[expression.length - 1] == '.';

    final bool lastIsUnarySign = expression.length >= 2
        && (expression[expression.length - 1] == '-' || expression[expression.length - 1] == '+')
        && calcLogic.isOperator(expression[expression.length - 2]);

    final bool startsWithUnarySign = expression.length == 1
        && (expression[0] == '-' || expression[0] == '+');

    if (calcLogic.isNumeric(newChar)) return true;

    if (newChar == '.') {
      if (expression.isEmpty) return false;
      if (lastIsOperator) return false;
      if (lastIsDot) return false;
      final String currentNumber = _getCurrentNumber(expression);
      if (currentNumber.contains('.')) return false;
      return true;
    }

    if (calcLogic.isOperator(newChar)) {
      if (expression.isEmpty) {
        return newChar == '-' || newChar == '+';
      }
      if (lastIsDot) return false;
      if (lastIsUnarySign || startsWithUnarySign) return false;
      if (lastIsOperator) {
        return newChar == '-' || newChar == '+';
      }
      return true;
    }
    return false;
  }

  String _getCurrentNumber(String expression) {
    for (int i = expression.length - 1; i >= 0; i--) {
      if (calcLogic.isOperator(expression[i]) && i != 0) {
        return expression.substring(i + 1);
      }
    }
    return expression;
  }

  bool canCalculate(String expression){
    return expression.isNotEmpty && calcLogic.isNumeric(expression[expression.length-1]);
  }
}