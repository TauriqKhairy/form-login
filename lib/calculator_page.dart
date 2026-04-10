import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String input = "";
  String result = "0";

  void onButtonClick(String value) {
    setState(() {
      if (value == "C") {
        input = "";
        result = "0";
      } else if (value == "=") {
        try {
          result = _calculate(input);
          input = result; // biar lanjut hitung lagi
        } catch (e) {
          result = "Error";
        }
      } else {
        input += value;
      }
    });
  }

  String _calculate(String exp) {
    try {
      exp = exp.replaceAll('×', '*').replaceAll('÷', '/');

      // Cari operator
      String operator = '';
      if (exp.contains('+'))
        operator = '+';
      else if (exp.contains('-'))
        operator = '-';
      else if (exp.contains('*'))
        operator = '*';
      else if (exp.contains('/'))
        operator = '/';

      List<String> parts = exp.split(operator);

      if (parts.length < 2) return "0";

      double num1 = double.parse(parts[0]);
      double num2 = double.parse(parts[1]);

      switch (operator) {
        case '+':
          return (num1 + num2).toString();
        case '-':
          return (num1 - num2).toString();
        case '*':
          return (num1 * num2).toString();
        case '/':
          return num2 != 0 ? (num1 / num2).toString() : "Error";
        default:
          return "0";
      }
    } catch (e) {
      return "Error";
    }
  }

  Widget buildButton(String text, {Color? color}) {
    return GestureDetector(
      onTap: () => onButtonClick(text),
      child: Container(
        decoration: BoxDecoration(
          color: color ?? Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(child: Text(text, style: const TextStyle(fontSize: 20))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator")),
      body: Column(
        children: [
          // DISPLAY
          Expanded(child: Text(result, style: const TextStyle(fontSize: 32))),

          // BUTTON GRID
          Expanded(
            flex: 2,
            child: GridView.count(
              crossAxisCount: 4,
              padding: const EdgeInsets.all(10),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                buildButton("7"),
                buildButton("8"),
                buildButton("9"),
                buildButton("×"),

                buildButton("4"),
                buildButton("5"),
                buildButton("6"),
                buildButton("-"),

                buildButton("1"),
                buildButton("2"),
                buildButton("3"),
                buildButton("+"),

                buildButton("C"),
                buildButton("0"),
                buildButton("÷"),
                buildButton("=", color: Colors.blue),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
