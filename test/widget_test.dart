// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:mid_term/main.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('Counter increments, decrements, updates status, and opens detail page',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify initial counter and status.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('Zero : 0'), findsOneWidget);

    // Tap '+' to increment to positive.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
    expect(find.text('Positive : 1'), findsOneWidget);

    // Tap '-' twice to reach negative.
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
    expect(find.text('Zero : 0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('-1'), findsOneWidget);
    expect(find.text('Negative : -1'), findsOneWidget);

    // Tap counter to navigate to DetailPage.
    await tester.tap(find.text('-1'));
    await tester.pumpAndSettle();

    expect(find.text('Final Result : -1'), findsOneWidget);
    expect(find.text('This is the detail page'), findsOneWidget);
  });
}
