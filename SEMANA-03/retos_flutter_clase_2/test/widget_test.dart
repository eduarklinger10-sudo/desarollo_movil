// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:clase_2_retos_flutter/main.dart';

void main() {
  testWidgets('Home screen loads and shows menu items', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Menú de Screens'), findsOneWidget);
    expect(find.text('Citas Médicas'), findsOneWidget);
    expect(find.text('Cotizador'), findsOneWidget);
    expect(find.text('Encuesta'), findsOneWidget);
    expect(find.text('Propinas'), findsOneWidget);
  });
}
