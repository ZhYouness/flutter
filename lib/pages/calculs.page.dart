import 'package:flutter/material.dart';

class Calculator {
  static String calculate(String a, String b, String operator) {
    final x = double.tryParse(a);
    final y = double.tryParse(b);
    if (x == null || y == null) return 'Invalid input';

    switch (operator) {
      case '+':
        return _format(x + y);
      case '-':
        return _format(x - y);
      case '*':
        return _format(x * y);
      case '/':
        if (y == 0) return 'Cannot divide by 0';
        return _format(x / y);
      default:
        return 'Unknown operator';
    }
  }

  static String _format(double value) {
    return value == value.truncateToDouble()
        ? value.toInt().toString()
        : value.toString();
  }
}

class CalculsPage extends StatefulWidget {
  const CalculsPage({super.key});

  @override
  State<CalculsPage> createState() => _CalculsPageState();
}

class _CalculsPageState extends State<CalculsPage> {
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();
  String _result = '';

  void _onOperator(String operator) {
    setState(() {
      _result = Calculator.calculate(
        _firstController.text,
        _secondController.text,
        operator,
      );
    });
  }

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // PopScope makes the system back button / gesture also send the result
    return PopScope<String>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.pop(context, _result);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Calculator'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Back to Home',
            // Return to Home and send the result back with the pop
            onPressed: () => Navigator.pop(context, _result),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Icon(Icons.calculate, size: 80),
              const SizedBox(height: 24),
              TextField(
                controller: _firstController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'First number',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _secondController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Second number',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final op in ['+', '-', '*', '/'])
                    ElevatedButton(
                      onPressed: () => _onOperator(op),
                      child: Text(op, style: const TextStyle(fontSize: 24)),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Result: $_result',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
