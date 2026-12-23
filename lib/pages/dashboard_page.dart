import 'package:material_ui/material_ui.dart';

import 'arithmetic_page.dart';
import 'area_of_circle_page.dart';
import 'simple_interest_page.dart';
import 'student_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DashboardTabs();
  }
}

class _DashboardTabs extends StatefulWidget {
  const _DashboardTabs();

  @override
  State<_DashboardTabs> createState() => _DashboardTabsState();
}

class _DashboardTabsState extends State<_DashboardTabs> {
  int _selectedIndex = 0;

  static const _pages = [
    AreaOfCirclePage(),
    SimpleInterestPage(),
    ArithmeticPage(),
    StudentPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard'), centerTitle: true),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF000080),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: 'AOC'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'SIP'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            label: 'AP',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Students',
          ),
        ],
      ),
    );
  }
}
