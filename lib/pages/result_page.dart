import 'package:material_ui/material_ui.dart';

class ResultPage extends StatelessWidget {
  final String title;
  final String result;

  const ResultPage({
    super.key,
    required this.title,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          result,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}