import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:student_grade_tracker_app/main.dart';

void main() {
  testWidgets('App launches on the Add Subject screen', (tester) async {
    await tester.pumpWidget(const StudentGradeTrackerApp());

    // The Add Subject form header and its submit button are visible at startup.
    expect(find.text('New Subject'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Add Subject'), findsOneWidget);
  });

  testWidgets('Adding a subject shows it in the list', (tester) async {
    await tester.pumpWidget(const StudentGradeTrackerApp());

    await tester.enterText(find.byType(TextFormField).first, 'Mathematics');
    await tester.enterText(find.byType(TextFormField).last, '85');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add Subject'));
    await tester.pumpAndSettle();

    // Switch to the Subjects tab and confirm the subject with its A grade.
    await tester.tap(find.text('Subjects'));
    await tester.pumpAndSettle();

    expect(find.text('Mathematics'), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
  });
}
