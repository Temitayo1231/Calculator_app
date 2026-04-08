import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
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
  String _display = '0';
  String _expression = '';
  double _num1 = 0;
  String _operator = '';
  bool _newNumber = true;

  void _onButton(String label) {
    setState(() {
      if (label == 'C') {
        _display = '0';
        _expression = '';
        _num1 = 0;
        _operator = '';
        _newNumber = true;
      } else if (label == '⌫') {
        if (_display.length > 1) {
          _display = _display.substring(0, _display.length - 1);
        } else {
          _display = '0';
        }
      } else if (['+', '-', '×', '÷'].contains(label)) {
        _num1 = double.parse(_display);
        _operator = label;
        _expression = '$_display $label';
        _newNumber = true;
      } else if (label == '=') {
        if (_operator.isEmpty) return;
        double num2 = double.parse(_display);
        double result = 0;
        switch (_operator) {
          case '+': result = _num1 + num2; break;
          case '-': result = _num1 - num2; break;
          case '×': result = _num1 * num2; break;
          case '÷': result = num2 != 0 ? _num1 / num2 : double.nan; break;
        }
        _expression = '$_expression $_display =';
        _display = result.isNaN
            ? 'Error'
            : result == result.truncateToDouble()
                ? result.toInt().toString()
                : result.toString();
        _operator = '';
        _newNumber = true;
      } else if (label == '.') {
        if (_newNumber) { _display = '0.'; _newNumber = false; return; }
        if (!_display.contains('.')) _display += '.';
      } else {
        if (_newNumber) { _display = label; _newNumber = false; }
        else { _display = _display == '0' ? label : _display + label; }
      }
    });
  }

  Widget _btn(String label, {Color? color, Color? textColor}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? const Color(0xFF333333),
            foregroundColor: textColor ?? Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          onPressed: () => _onButton(label),
          child: Text(label, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color orange = Color(0xFFFF9500);
    const Color dark = Color(0xFF1C1C1E);
    const Color medium = Color(0xFF2C2C2E);

    return Scaffold(
      backgroundColor: dark,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(_expression, style: const TextStyle(color: Colors.grey, fontSize: 18)),
                    const SizedBox(height: 8),
                    Text(_display,
                        style: const TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.w300),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(children: [
                Row(children: [
                  _btn('C', color: medium, textColor: Colors.red),
                  _btn('⌫', color: medium, textColor: Colors.orange),
                  _btn('%', color: medium),
                  _btn('÷', color: orange),
                ]),
                Row(children: [_btn('7'), _btn('8'), _btn('9'), _btn('×', color: orange)]),
                Row(children: [_btn('4'), _btn('5'), _btn('6'), _btn('-', color: orange)]),
                Row(children: [_btn('1'), _btn('2'), _btn('3'), _btn('+', color: orange)]),
                Row(children: [
                  _btn('0'),
                  _btn('.'),
                  _btn('=', color: orange),
                ]),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
