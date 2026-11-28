import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:social_media_app/main.dart';

void main() {
  // Firebase-dependent login flow starts after the splash delay; test the shell.
  testWidgets('splash shell renders before Firebase navigation',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(find.byType(Scaffold), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
