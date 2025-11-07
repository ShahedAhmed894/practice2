import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Calculator(),
    );
  }
}

class Calculator extends StatefulWidget {
  @override
  _CalculatorState createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String display = '0';
  String previousNumber = '';
  String operation = '';
  bool waitingForOperand = false;

  void inputNumber(String number) {
    setState(() {
      if (waitingForOperand) {
        display = number;
        waitingForOperand = false;
      } else {
        display = display == '0' ? number : display + number;
      }
    });
  }

  void inputOperation(String nextOperation) {
    setState(() {
      if (previousNumber.isEmpty) {
        previousNumber = display;
      } else if (!waitingForOperand) {
        calculate();
      }

      waitingForOperand = true;
      operation = nextOperation;
    });
  }

  void calculate() {
    double prev = double.parse(previousNumber);
    double current = double.parse(display);
    double result = 0;

    switch (operation) {
      case '+':
        result = prev + current;
        break;
      case '-':
        result = prev - current;
        break;
      case '×':
        result = prev * current;
        break;
      case '÷':
        result = current != 0 ? prev / current : 0;
        break;
      default:
        return;
    }

    setState(() {
      display = result % 1 == 0 ? result.toInt().toString() : result.toString();
      previousNumber = '';
      operation = '';
      waitingForOperand = true;
    });
  }

  void clear() {
    setState(() {
      display = '0';
      previousNumber = '';
      operation = '';
      waitingForOperand = false;
    });
  }

  void clearEntry() {
    setState(() {
      display = '0';
    });
  }

  void backspace() {
    setState(() {
      if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = '0';
      }
    });
  }

  void inputDecimal() {
    setState(() {
      if (waitingForOperand) {
        display = '0.';
        waitingForOperand = false;
      } else if (!display.contains('.')) {
        display = display + '.';
      }
    });
  }

  Widget buildButton(String text, {Color? color, Color? textColor, VoidCallback? onPressed}) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[300],
            foregroundColor: textColor ?? Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: EdgeInsets.all(20),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Calculator'),
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Text(
                display,
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Container(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        buildButton('AC', color: Colors.grey[600], textColor: Colors.white, onPressed: clear),
                        buildButton('CE', color: Colors.grey[600], textColor: Colors.white, onPressed: clearEntry),
                        buildButton('⌫', color: Colors.grey[600], textColor: Colors.white, onPressed: backspace),
                        buildButton('÷', color: Colors.orange, textColor: Colors.white, onPressed: () => inputOperation('÷')),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        buildButton('7', onPressed: () => inputNumber('7')),
                        buildButton('8', onPressed: () => inputNumber('8')),
                        buildButton('9', onPressed: () => inputNumber('9')),
                        buildButton('×', color: Colors.orange, textColor: Colors.white, onPressed: () => inputOperation('×')),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        buildButton('4', onPressed: () => inputNumber('4')),
                        buildButton('5', onPressed: () => inputNumber('5')),
                        buildButton('6', onPressed: () => inputNumber('6')),
                        buildButton('-', color: Colors.orange, textColor: Colors.white, onPressed: () => inputOperation('-')),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        buildButton('1', onPressed: () => inputNumber('1')),
                        buildButton('2', onPressed: () => inputNumber('2')),
                        buildButton('3', onPressed: () => inputNumber('3')),
                        buildButton('+', color: Colors.orange, textColor: Colors.white, onPressed: () => inputOperation('+')),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Container(
                            margin: EdgeInsets.all(4),
                            child: ElevatedButton(
                              onPressed: () => inputNumber('0'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey[300],
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: EdgeInsets.all(20),
                              ),
                              child: Text(
                                '0',
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                        buildButton('.', onPressed: inputDecimal),
                        buildButton('=', color: Colors.orange, textColor: Colors.white, onPressed: calculate),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}