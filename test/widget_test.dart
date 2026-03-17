// This is a basic Flutter widget test.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gestion_etudiants/main.dart';

void main() {
  testWidgets('App renders home page', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that the home page is displayed
    expect(find.text('Liste des étudiants'), findsOneWidget);
  });
}
