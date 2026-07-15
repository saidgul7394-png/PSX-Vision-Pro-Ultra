import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:psx_vision_pro_ultra/main.dart';

void main() {
  testWidgets('App renders MaterialApp correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: PSXVisionProApp(),
      ),
    );

    // Verify splash elements exist or can render.
    expect(find.byType(MaterialApp), findsOneWidget);

    // Pump to let the 3-second splash delay complete and settle animations.
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });
}
