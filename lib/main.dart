import 'package:material_ui/material_ui.dart';

import 'pages/dashboard_page.dart';

void main() {
  runApp(const ClassworkApp());
}

class ClassworkApp extends StatelessWidget {
  const ClassworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'classwork3',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2196F3)),
        scaffoldBackgroundColor: const Color(0xFFFFF8FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2196F3),
          foregroundColor: Colors.black,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Colors.grey),
          ),
        ),
      ),
      home: const DashboardPage(),
    );
  }
}
