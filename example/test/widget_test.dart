import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('FAB Hello World renders and counter increments',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FabExampleApp());

    expect(find.text('Hello FAB! 🌉'), findsOneWidget);
    expect(find.text('Counter: 0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Counter: 1'), findsOneWidget);
  });
}
