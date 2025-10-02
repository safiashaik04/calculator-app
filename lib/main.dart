import 'package:flutter/material.dart';
import 'dart:ui' show lerpDouble;

void main() => runApp(CalculatorApp());

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepOrange,
      ),
      home: CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  @override
  _CalculatorHomeState createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String _displayText = '0';
  double _firstNum = 0;
  double _secondNum = 0;
  String _operator = '';
  bool _decimalEntered = false;

  void _numClick(String text) {
    setState(() {
      if (_displayText == '0') {
        _displayText = text;
      } else {
        _displayText += text;
      }
    });
  }

  void _operatorClick(String op) {
    setState(() {
      _firstNum = double.parse(_displayText);
      _operator = op;
      _displayText = '0';
      _decimalEntered = false;
    });
  }

  void _calculate() {
    setState(() {
      _secondNum = double.parse(_displayText);

      if (_operator == '+') {
        _displayText = (_firstNum + _secondNum).toString();
      } else if (_operator == '-') {
        _displayText = (_firstNum - _secondNum).toStringAsFixed(2);
      } else if (_operator == '*') {
        _displayText = (_firstNum * _secondNum).toString();
      } else if (_operator == '/') {
        if (_secondNum != 0) {
          _displayText = (_firstNum / _secondNum).toString();
        } else {
          _displayText = "Error";
        }
      }

      _operator = '';
      _decimalEntered = false;
    });
  }

  void _clear() {
    setState(() {
      _displayText = '0';
      _firstNum = 0;
      _secondNum = 0;
      _operator = '';
      _decimalEntered = false;
    });
  }

  void _decimalClick() {
    setState(() {
      if (!_decimalEntered) {
        _displayText += '.';
        _decimalEntered = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,  // dark background
      appBar: AppBar(
        title: Text('Calculator'),
        backgroundColor: Colors.grey[900],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(20),
            alignment: Alignment.centerRight,
            child: Text(
              _displayText,
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          Divider(color: Colors.white54),

          Expanded(
            child: Column(
              children: <Widget>[
                _buildButtonRow(['7', '8', '9', '/']),
                _buildButtonRow(['4', '5', '6', '*']),
                _buildButtonRow(['1', '2', '3', '-']),
                _buildButtonRow(['0', '.', '=', '+']),
                _buildButtonRow(['Clear'], isSingleRow: true, backgroundColor: Colors.redAccent),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtonRow(List<String> buttons,
      {bool isSingleRow = false, Color backgroundColor = Colors.blueAccent}) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: buttons.map((text) {
          Color btnColor;

          // Decide button colors
          if (text == 'Clear') {
            btnColor = Colors.redAccent;
          } else if (text == '=' || text == '+' || text == '-' || text == '*' || text == '/') {
            btnColor = Colors.deepOrange;
          } else {
            btnColor = Colors.grey[800]!;
          }

          return isSingleRow
              ? Expanded(
                  flex: 4,
                  child: _buildButton(text, backgroundColor: btnColor),
                )
              : Expanded(
                  child: _buildButton(text, backgroundColor: btnColor),
                );
        }).toList(),
      ),
    );
  }

  Widget _buildButton(String text, {Color backgroundColor = Colors.blueAccent}) {
    return Container(
      margin: EdgeInsets.all(5),
      child: ElevatedButton(
        onPressed: () {
          if (text == 'Clear') {
            _clear();
          } else if (text == '=') {
            _calculate();
          } else if (text == '+' || text == '-' || text == '*' || text == '/') {
            _operatorClick(text);
          } else if (text == '.') {
            _decimalClick();
          } else {
            _numClick(text);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: EdgeInsets.all(20),
          shadowColor: Colors.black,
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
