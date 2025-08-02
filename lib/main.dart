import 'package:flutter/material.dart';
import 'package:flutter_calc/botton_widget.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String result = ''; // Displayed text

  void onButtonClick(String value) {
    setState(() {
      if (value == 'AC') {
        result = '';
      } else if (value == '<') {
        if (result.isNotEmpty) {
          result = result.substring(0, result.length - 1);
        }
      } else if (value == '=') {
        try {
          result = _evaluateExpression(result);
        } catch (e) {
          result = 'Error';
        }
      } else {
        result += value;
      }
    });
  }

  String _evaluateExpression(String expression) {
    expression = expression.replaceAll('X', '*');

    try {
      Parser parser = Parser();
      Expression exp = parser.parse(expression);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      return eval.toString().endsWith('.0')
          ? eval.toInt().toString()
          : eval.toString();
    } catch (e) {
      return 'Error';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: Container(
            margin: const EdgeInsets.only(left: 8),
            child: const Text(
              'Calculator',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              // Display Area
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  alignment: Alignment.bottomRight,
                  child: Text(
                    result,
                    style: const TextStyle(fontSize: 48, color: Colors.black),
                  ),
                ),
              ),

              // Buttons Area
              Expanded(flex: 2, child: buildbButtons(onButtonClick)),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildbButtons(Function(String) onClick) => Container(
  padding: const EdgeInsets.all(16),
  decoration: const BoxDecoration(
    color: Colors.black,
    borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
  ),
  child: Column(
    children: <Widget>[
      buildBottunRow('AC', '<', '', '/', onClick),
      buildBottunRow('7', '8', '9', 'X', onClick),
      buildBottunRow('4', '5', '6', '-', onClick),
      buildBottunRow('1', '2', '3', '+', onClick),
      buildBottunRow('0', '.', '', '=', onClick),
    ],
  ),
);

Widget buildBottunRow(
  String first,
  String second,
  String third,
  String fourth,
  Function(String) onClick,
) {
  final row = [first, second, third, fourth];
  return Expanded(
    child: Row(
      children: row.map((text) {
        return Expanded(
          child: BottonWidget(
            text: text,
            onClicked: () => onClick(text),
            onClickedLong: () => onClick(text),
          ),
        );
      }).toList(),
    ),
  );
}
