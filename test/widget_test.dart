import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:midterm_exam/main.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('delete and add update list and AppBar count',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('4 student'), findsOneWidget);

    // Delete first student
    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pumpAndSettle();
    expect(find.text('3 student'), findsOneWidget);
    expect(find.text('name: Mohamed Ali'), findsNothing);

    // Open dialog and add a student
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await tester.pumpAndSettle();
    expect(find.text('Add Student'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Name Student'), 'Ali');
    await tester.enterText(find.widgetWithText(TextField, 'Id Student'), '999');
    await tester.enterText(find.widgetWithText(TextField, 'Avg'), '88');
    await tester.tap(find.widgetWithText(TextButton, 'Add'));
    await tester.pumpAndSettle();

    expect(find.text('Add Student'), findsNothing); // dialog closed
    expect(find.text('4 student'), findsOneWidget);
    expect(find.text('name: Ali'), findsOneWidget);
  });
}
