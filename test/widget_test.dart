// Basic Flutter widget smoke test for Astro Con Murena.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:astro_con_murena/main.dart';

void main() {
  testWidgets('App builds and shows MaterialApp', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
