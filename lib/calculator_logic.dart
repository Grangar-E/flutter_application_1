import 'dart:math';

class CalculatorLogic {
  String displayText = '0';       
  double? firstNumber;            
  String? operation;              
  bool isNewNumber = true;     

  void clear() {
    displayText = '0';
    firstNumber = null;
    operation = null;
    isNewNumber = true;
  }
  void addDigit(String digit) {
    if (isNewNumber) {
      displayText = digit;
      isNewNumber = false;
    } 
    else {
      if (displayText == '0' && digit != '.') {
        displayText = digit;
      } 
      else if (digit == '.' && displayText.contains('.')) {
        return;
      } 
      else {
        displayText += digit;
      }
    }
  }
  void chooseOperation(String op) {
    double currentNumber = double.tryParse(displayText) ?? 0.0;
    firstNumber = currentNumber;
    operation = op;
    isNewNumber = true; 
  }
  void calculate() {
  if (firstNumber == null || operation == null) {
    return;
  }
  double secondNumber = double.tryParse(displayText) ?? 0.0;
  double result = 0.0;
  if (operation == '+') {
    result = firstNumber! + secondNumber;
  } else if (operation == '-') {
    result = firstNumber! - secondNumber;
  } else if (operation == '*') {
    result = firstNumber! * secondNumber;
  } else if (operation == '/') {
    if (secondNumber == 0) {
      displayText = 'Ошибка';
      firstNumber = null;
      operation = null;
      isNewNumber = true;
      return;
    }
    result = firstNumber! / secondNumber;
  } 
  if (result % 1 == 0) {
    displayText = result.toInt().toString();
  } else {
    displayText = result.toString();
  }
  firstNumber = result;
  operation = null;     
  isNewNumber = true;   
  }
  void percent() {
  if (displayText == 'Ошибка' || displayText == '0') {
    return;
  }
  double currentNumber = double.tryParse(displayText) ?? 0.0;
  double result = currentNumber / 100;
  if (result % 1 == 0) {
    displayText = result.toInt().toString(); 
  } else {
    displayText = result.toString();
  }
  isNewNumber = true; 
  }
  void sinus() {
  if (displayText == 'Ошибка' || displayText == '0') {
    return;
  }
  double currentNumber = double.tryParse(displayText) ?? 0.0;
  double radians = currentNumber * (pi / 180);
  double rawresult = sin(radians);
  double result = double.parse(rawresult.toStringAsFixed(10));
  if (result % 1 == 0) {
    displayText = result.toInt().toString(); 
  } else {
    displayText = result.toString();
  }
  isNewNumber = true; 
  }
  void cosinus() {
  if (displayText == 'Ошибка' || displayText == '0') {
    return;
  }
  double currentNumber = double.tryParse(displayText) ?? 0.0;
  double radians = currentNumber * (pi / 180);
  double rawresult = cos(radians);
  double result = double.parse(rawresult.toStringAsFixed(10));
  if (result % 1 == 0) {
    displayText = result.toInt().toString(); 
  } else {
    displayText = result.toString();
  }
  isNewNumber = true; 
  }
  void factorial() {
  if (displayText == 'Ошибка' || displayText == '0') {
    return;
  }
  double currentNumber = double.tryParse(displayText) ?? 0.0;
  if (currentNumber <= 0)
  {
    displayText = 'Ошибка';
    firstNumber = null;
    operation = null;
    isNewNumber = true;
    return;
  }
  double result = 1;
  for (int i = 2; i <= currentNumber; i++) {
    result *= i;
  }
  if (result % 1 == 0) {
    displayText = result.toInt().toString(); 
  } else {
    displayText = result.toString();
  }
  isNewNumber = true; 
  }
}
