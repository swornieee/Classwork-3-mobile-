import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:classwork3/main.dart';

void main() {
  testWidgets('dashboard opens each requested page', (tester) async {
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const ClassworkApp());

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Area of Circle'), findsOneWidget);

    await tester.tap(find.text('SIP'));
    await tester.pumpAndSettle();
    expect(find.text('Simple Interest'), findsOneWidget);

    await tester.tap(find.text('AP'));
    await tester.pumpAndSettle();
    expect(find.text('First number'), findsOneWidget);

    await tester.tap(find.text('Students'));
    await tester.pumpAndSettle();
    expect(find.text('Name'), findsOneWidget);
  });

  testWidgets('circle area calculator displays the calculated area', (
    tester,
  ) async {
    await tester.pumpWidget(const ClassworkApp());
    expect(find.text('Result : 0.0'), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('radius-field')), '5');
    await tester.tap(find.text('Calculate'));
    await tester.pumpAndSettle();

    expect(find.text('Result : 78.5'), findsOneWidget);
  });

  testWidgets('arithmetic calculator rejects division by zero', (tester) async {
    await tester.pumpWidget(const ClassworkApp());
    await tester.tap(find.text('AP'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), '8');
    await tester.enterText(find.byType(TextFormField).at(1), '0');
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('/').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calculate'));
    await tester.pumpAndSettle();

    expect(find.text('Cannot divide by zero'), findsOneWidget);
  });
}
