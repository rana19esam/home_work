import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ejar/main.dart';

void main() {
  testWidgets('Ejar app smoke test', (WidgetTester x) async {
    await x.pumpWidget(const EjarApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
