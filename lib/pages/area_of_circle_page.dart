import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'result_page.dart';

class AreaOfCirclePage extends StatelessWidget {
  AreaOfCirclePage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _radiusController = TextEditingController();

  // Area = pi * r * r
  void calculateArea(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final radius = double.parse(_radiusController.text);
    final area = pi * radius * radius;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          title: 'Area of Circle',
          result: 'Area: ${area.toStringAsFixed(2)}',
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
              'Area of Circle',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter radius',
                prefixIcon: Icon(Icons.circle_outlined),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'This field is required';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                if (double.parse(value) <= 0) {
                  return 'Radius must be greater than zero';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () => calculateArea(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Calculate Area'),
            ),
          ],
        ),
      ),
    );
  }
}