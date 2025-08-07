import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calculator',
      home: CalculatorScreen(),
    );
  }
}

// ... (previous code)
class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _input = '';
  double _result = 0.0;

  void _updateInput(String value) {
    setState(() {
      _input += value;
    });
  }

  void _calculateResult() {
    try {
      setState(() {
        _result = eval(_input);
        _input = _result.toString();
      });
    } catch (e) {
      setState(() {
        _input = 'Error';
      });
    }
  }

  void _clearInput() {
    setState(() {
      _input = '';
      _result = 0.0;
    });
  }

  void _deleteLastInput() {
    setState(() {
      if (_input.isNotEmpty) {
        _input = _input.substring(0, _input.length - 1);
      }
    });
  }
  void _clearFromIndex(int startIndex) {
  setState(() {
    if (startIndex >= 0 && startIndex < _input.length) {
      _input = _input.substring(0, startIndex);
    }
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculator'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(16.0),
              color: Colors.grey[200],
              child: Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  _input,
                  style: TextStyle(fontSize: 24.0),
                ),
              ),
            ),
          ),
          buildButtonRow(['7', '8', '9', '/']),
          buildButtonRow(['4', '5', '6', 'x']),
          buildButtonRow(['1', '2', '3', '-']),
          buildButtonRow(['C', '0', '<', '=', '+']), // '<' added for delete
          buildButtonRow(['.', '(', ')', '']), // Added decimal point and placeholders
        ],
      ),
    );
  }

  Widget buildButtonRow(List<String> buttons) {
    return Expanded(
      child: Row( 
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: buttons
            .map((button) => CalculatorButton(
                  text: button,
                  onPressed: () {
                    if (button == '=') {
                      _calculateResult();
                    } else if (button == 'C') {
                      _clearInput();
                    } else if (button == '<') {
                      _deleteLastInput();
                    } else {
                      _updateInput(button);
                    }
                  },
                ))
            .toList(),
      ),
    );
  }
}

// ... (CalculatorButton class remains the same)




class CalculatorButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CalculatorButton({required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(fontSize: 24.0),
        ),
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(Colors.grey[300]),
        ),
      ),
    );
  }
}

double eval(String expression) {
  // Remove unnecessary spaces
  expression = expression.replaceAll(' ', '');

  // Evaluating basic arithmetic operations (+, -, *, /)
  try {
    return Function.apply(_calculate, [expression]);
  } catch (e) {
    return double.nan; // Return NaN if an error occurs during evaluation
  }
}

double _calculate(String expression) {
  if (expression.contains('+')) {
    var operands = expression.split('+');
    return double.parse(operands[0]) + double.parse(operands[1]);
  } else if (expression.contains('-')) {
    var operands = expression.split('-');
    return double.parse(operands[0]) - double.parse(operands[1]);
  } else if (expression.contains('x')) {
    var operands = expression.split('x');
    return double.parse(operands[0]) * double.parse(operands[1]);
  } else if (expression.contains('/')) {
    var operands = expression.split('/');
    return double.parse(operands[0]) / double.parse(operands[1]);
  } else {
    return double.parse(expression);
  }
}

