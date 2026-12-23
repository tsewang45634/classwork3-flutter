import 'package:material_ui/material_ui.dart';
import 'result_page.dart';

class ArithmeticPage extends StatelessWidget {
  ArithmeticPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();

  // Do the calculation for the button that is pressed
  void calculate(BuildContext context, String operator) {
    if (!_formKey.currentState!.validate()) return;

    final first = double.parse(_firstController.text);
    final second = double.parse(_secondController.text);

    String result;

    if (operator == '+') {
      result = 'Result: ${first + second}';
    } else if (operator == '-') {
      result = 'Result: ${first - second}';
    } else if (operator == '*') {
      result = 'Result: ${first * second}';
    } else if (second == 0) {
      result = 'Cannot divide by zero';
    } else {
      result = 'Result: ${first / second}';
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          title: 'Arithmetic',
          result: result,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Arithmetic',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _firstController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter first number',
                prefixIcon: Icon(Icons.numbers),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'This field is required';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: _secondController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter second number',
                prefixIcon: Icon(Icons.numbers),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'This field is required';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () => calculate(context, '+'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Add'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => calculate(context, '-'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Subtract'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => calculate(context, '*'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Multiply'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => calculate(context, '/'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Divide'),
            ),
          ],
        ),
      ),
    );
  }
}