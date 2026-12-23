import 'package:material_ui/material_ui.dart';

import '../models/simple_interest_model.dart';
import '../widgets/input_field.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _formKey = GlobalKey<FormState>();
  final _principal = TextEditingController();
  final _rate = TextEditingController();
  final _time = TextEditingController();
  String? _result;

  @override
  void dispose() {
    _principal.dispose();
    _rate.dispose();
    _time.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;
    final model = SimpleInterestModel(
      principal: double.parse(_principal.text),
      rate: double.parse(_rate.text),
      time: double.parse(_time.text),
    );
    setState(() => _result = 'Interest: ${model.interest.toStringAsFixed(2)}');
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
            const Text('Simple Interest', style: TextStyle(fontSize: 24)),
            InputField(
              controller: _principal,
              label: 'Principal',
              numeric: true,
              allowNegative: false,
            ),
            InputField(
              controller: _rate,
              label: 'Rate (%)',
              numeric: true,
              allowNegative: false,
            ),
            InputField(
              controller: _time,
              label: 'Time (years)',
              numeric: true,
              allowNegative: false,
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
