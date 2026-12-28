import 'package:flutter/material.dart';
import 'calculator_logic.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => CalculatorScreenState();
}

class CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorLogic logic = CalculatorLogic();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 221, 56, 174),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Text(
                  logic.displayText,
                  style: const TextStyle(color: Colors.white, fontSize: 80, fontWeight: FontWeight.w300),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  Expanded(child: Row(children: [
                    CalcButton(text: 'C', color: const Color(0xFFA5A5A5), textColor: Colors.black, onTap: () => setState(() => logic.clear())),
                    CalcButton(text: '%', color: const Color(0xFFFF9F0A), onTap: () => setState(() => logic.percent())),
                    CalcButton(text: '÷', color: const Color(0xFFFF9F0A), onTap: () => setState(() => logic.chooseOperation('/'))),
                  ])),
                  Expanded(child: Row(children: [
                    CalcButton(text: '7', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('7'))),
                    CalcButton(text: '8', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('8'))),
                    CalcButton(text: '9', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('9'))),
                    CalcButton(text: '×', color: const Color(0xFFFF9F0A), onTap: () => setState(() => logic.chooseOperation('*'))),
                  ])),
                  Expanded(child: Row(children: [
                    CalcButton(text: '4', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('4'))),
                    CalcButton(text: '5', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('5'))),
                    CalcButton(text: '6', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('6'))),
                    CalcButton(text: '−', color: const Color(0xFFFF9F0A), onTap: () => setState(() => logic.chooseOperation('-'))),
                  ])),
                  Expanded(child: Row(children: [
                    CalcButton(text: '1', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('1'))),
                    CalcButton(text: '2', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('2'))),
                    CalcButton(text: '3', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('3'))),
                    CalcButton(text: '+', color: const Color(0xFFFF9F0A), onTap: () => setState(() => logic.chooseOperation('+'))),
                  ])),
                  Expanded(child: Row(children: [
                    CalcButton(text: '0', color: const Color.fromARGB(255, 68, 192, 43), flex: 2, onTap: () => setState(() => logic.addDigit('0'))),
                    CalcButton(text: ',', color: const Color.fromARGB(255, 68, 192, 43), onTap: () => setState(() => logic.addDigit('.'))),
                    CalcButton(text: '=', color: const Color(0xFFFF9F0A), onTap: () => setState(() => logic.calculate())),
                    CalcButton(text: 'sin', color: const Color(0xFFFF9F0A), onTap: () => setState(() => logic.sinus())),
                    CalcButton(text: 'cos', color: const Color(0xFFFF9F0A), onTap: () => setState(() => logic.cosinus())),
                    CalcButton(text: '!', color: const Color(0xFFFF9F0A), onTap: () => setState(() => logic.factorial())),
                  ])),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class CalcButton extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;
  final Function() onTap;
  final int flex;

  const CalcButton({
    super.key,
    required this.text,
    required this.color,
    this.textColor = Colors.white,
    required this.onTap,
    this.flex = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(20),
          ),
          onPressed: onTap,
          child: Text(
            text,
            style: TextStyle(fontSize: 28, color: textColor, fontWeight: FontWeight.w400),
          ),
        ),
      ),
    );
  }
}