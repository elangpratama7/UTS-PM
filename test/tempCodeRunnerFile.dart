// ...existing code...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../lib/main.dart';

void main() {
  testWidgets('App boots and shows MaterialApp', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const MyShopMiniApp());
    await tester.pumpAndSettle();

    // Verify that a MaterialApp is present (basic smoke test)
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
// ...existing code...