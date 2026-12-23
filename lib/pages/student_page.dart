import 'package:material_ui/material_ui.dart';

import '../models/student_model.dart';
import '../widgets/input_field.dart';

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _roll = TextEditingController();
  final _className = TextEditingController();
  StudentModel? _student;

  @override
  void dispose() {
    _name.dispose();
    _roll.dispose();
    _className.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _student = StudentModel(
        name: _name.text,
        rollNumber: _roll.text,
        className: _className.text,
      );
    });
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
            const Text('Student Details', style: TextStyle(fontSize: 24)),
            InputField(controller: _name, label: 'Name'),
            InputField(controller: _roll, label: 'Roll number'),
            InputField(controller: _className, label: 'Class'),
            ElevatedButton(onPressed: _save, child: const Text('Save')),
            if (_student != null)
              Text(
                'Name: ${_student!.name}\n'
                'Roll number: ${_student!.rollNumber}\n'
                'Class: ${_student!.className}',
              ),
          ],
        ),
      ),
    );
  }
}
