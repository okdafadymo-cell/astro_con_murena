// Basic Flutter widget smoke test for Astro Con Murena.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:astro_con_murena/main.dart';
import 'package:astro_con_murena/services/language_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('App builds and shows MaterialApp', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<LanguageService>.value(
        value: LanguageService(),
        child: const MyApp(),
      ),
    );
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
