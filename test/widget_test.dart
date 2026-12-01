import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wheather_detection_app/main.dart';

void main() {
  testWidgets('WeatherApp loads smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const WeatherApp());
    await tester.pump(const Duration(seconds: 1));

    // Verify that WeatherApp renders
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
