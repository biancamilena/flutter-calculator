import 'package:flutter/material.dart';
import 'package:expressions/expressions.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator App',
      debugShowCheckedModeBanner: false,
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '';

void _onButtonPressed(String value) {
  setState(() {
    if (value == 'C') {
      _expression = '';
      _result = '';
    } else if (value == '<-') {
      if (_expression.isNotEmpty) {
        _expression = _expression.substring(0, _expression.length - 1);
      }
    } else if (value == '=') {
      _calculateResult();
    } else {
      _expression += value;
    }
  });
}

  void _calculateResult() {
    try {
      String exp = _expression.replaceAll('x', '*');

      final expression = Expression.parse(exp);
      final evaluator = const ExpressionEvaluator();
      final result = evaluator.eval(expression, {});

      _result = result.toString();

      _expression = '$_expression = $_result';
    } catch (e) {
      _result = 'Error';
      _expression = '';
    }
  }

  Widget _buildButton(String text,
      {Color color = Colors.blue, double fontSize = 20}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(20),
          ),
          onPressed: () => _onButtonPressed(text),
          child: Text(
            text,
            style: TextStyle(fontSize: fontSize, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(List<String> buttons) {
    return Row(
      children: buttons
          .map((btn) => _buildButton(
                btn,
                color: _isOperator(btn) ? Colors.orange : Colors.blue,
              ))
          .toList(),
    );
  }

  bool _isOperator(String x) {
    return ['+', '-', '*', '/', '=', 'C'].contains(x);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bianca Calculator'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            alignment: Alignment.centerRight,
            color: Colors.black,
            width: double.infinity,
            child: Text(
              _expression.isEmpty ? '0' : _expression,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: Column(
              children: [
                _buildRow(['7', '8', '9', '/']),
                _buildRow(['4', '5', '6', '*']),
                _buildRow(['1', '2', '3', '-']),
                _buildRow(['0', 'C', '=', '+']),
              ],
            ),
          ),
        ],
      ),
    );
  }
}