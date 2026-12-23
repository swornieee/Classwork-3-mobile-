import 'dart:math' show pi;

import 'package:material_ui/material_ui.dart';

import '../widgets/input_field.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final _formKey = GlobalKey<FormState>();
  final _radius = TextEditingController();
  String _result = '0.0';

  @override
  void dispose() {
    _radius.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;
    final radius = double.parse(_radius.text);
    setState(() => _result = (pi * radius * radius).toStringAsFixed(1));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Text('Area of Circle', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 26),
            InputField(
              key: const ValueKey('radius-field'),
              controller: _radius,
              label: 'Enter Radius',
              numeric: true,
              allowNegative: false,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF8F0FA),
                  foregroundColor: Colors.black54,
                  shape: const StadiumBorder(),
                ),
                onPressed: _calculate,
                child: const Text('Calculate'),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Result : $_result',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
