import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:money_tracker_app/main.dart';

void main() {
  testWidgets('Money Tracker App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that our app loads properly
    expect(find.byType(MaterialApp), findsOneWidget);
    
    // You can add more specific tests here for your money tracker features
    // For example:
    // expect(find.text('Statistics'), findsOneWidget);
    // expect(find.text('Add'), findsOneWidget);
  });
}