class CalculatorLogic {
  bool isNumeric(String str) {
    return double.tryParse(str) != null;
  }

  void setLists(List<double> numberList, List<String> operatorList, String expression){
    String numberStr = "";

    for(int i = 0; i < expression.length; i++){

      String ch = expression[i];

      if(isNumeric(ch)){
        if(numberList.length - operatorList.length > 1){
          numberStr += ch;
        }
        else{
          numberStr += ch;
        }
      }
      else if(ch == "."){
        numberStr += ch;
      }
      else if(isOperator(ch)){
        if(numberStr.isNotEmpty){
          numberList.add(double.parse(numberStr));
          numberStr = "";
        }

        if(operatorList.length + 1 - numberList.length > 0 && (ch == "-" || ch == "+")){
          numberStr += ch;
        }
        else{
          operatorList.add(ch);
        }
      }
    }
    if(numberStr.isNotEmpty){
      numberList.add(double.parse(numberStr));
    }
  }

  double calculate(String expression){
    List<double> numberList = [];
    List<String> operatorList = [];

    setLists(numberList, operatorList, expression);

    for(int i = 0; i < operatorList.length; i++){
      double? result;
      if(operatorList[i] == "*"){
        result = numberList[i] * numberList[i + 1];
      }
      else if(operatorList[i] == "/"){
        result = numberList[i] / numberList[i + 1];
      }
      if(result == null) continue;
      numberList.removeAt(i+1);
      numberList[i] = result;
      operatorList.removeAt(i);
      i = i-1;
    }

    for(int i = 0; i < operatorList.length; i++){
      double? result;
      if(operatorList[i] == "+"){
        result = numberList[i] + numberList[i + 1];
      }
      else if(operatorList[i] == "-"){
        result = numberList[i] - numberList[i + 1];
      }

      if(result == null) continue;
      numberList.removeAt(i+1);
      numberList[i] = result;
      operatorList.removeAt(i);
      i = i-1;
    }

    return numberList[0];
  }

  bool isOperator(String value){
    return value == "+" || value == "-" || value == "*" || value == "/";
  }
}