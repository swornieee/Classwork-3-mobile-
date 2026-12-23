import 'package:material_ui/material_ui.dart';

import '../models/arithmetic_model.dart';
import '../utils/alert_dialogue.dart';
import '../widgets/input_field.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _formKey = GlobalKey<FormState>();
  final _first = TextEditingController();
  final _second = TextEditingController();
  String _operation = '+';
  String? _result;

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  Future<void> _calculate() async {
    if (!_formKey.currentState!.validate()) return;
    final secondNumber = double.parse(_second.text);
    if (_operation == '/' && secondNumber == 0) {
      await showMessageDialog(
        context,
        title: 'Invalid operation',
        message: 'Cannot divide by zero',
      );
      return;
    }

    final model = ArithmeticModel(
      firstNumber: double.parse(_first.text),
      secondNumber: secondNumber,
      operation: _operation,
    );
    setState(() => _result = 'Result: ${model.calculate()}');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Text('Arithmetic', style: TextStyle(fontSize: 24)),
            InputField(
              controller: _first,
              label: 'First number',
              numeric: true,
            ),
            DropdownButtonFormField<String>(
              initialValue: _operation,
              items: const [
                DropdownMenuItem(value: '+', child: Text('+')),
                DropdownMenuItem(value: '-', child: Text('-')),
                DropdownMenuItem(value: '*', child: Text('*')),
                DropdownMenuItem(value: '/', child: Text('/')),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _operation = value);
              },
            ),
            InputField(
              controller: _second,
              label: 'Second number',
              numeric: true,
            ),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('Calculate'),
            ),
            if (_result != null) Text(_result!),
          ],
        ),
      ),
    );
  }
}
