import 'package:material_ui/material_ui.dart';

class InputField extends StatelessWidget {
  const InputField({
    super.key,
    required this.controller,
    required this.label,
    this.numeric = false,
    this.allowNegative = true,
    this.required = true,
  });

  final TextEditingController controller;
  final String label;
  final bool numeric;
  final bool allowNegative;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: numeric
          ? const TextInputType.numberWithOptions(decimal: true, signed: true)
          : TextInputType.text,
      decoration: InputDecoration(labelText: label),
      validator: (value) {
        final text = value?.trim() ?? '';
        if (required && text.isEmpty) return 'Required';
        if (!numeric || text.isEmpty) return null;
        final number = double.tryParse(text);
        if (number == null || !number.isFinite) return 'Enter a number';
        if (!allowNegative && number < 0) return 'Enter zero or greater';
        return null;
      },
    );
  }
}
