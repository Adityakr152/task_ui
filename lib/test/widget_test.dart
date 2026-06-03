import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../main.dart';


void main() {
  testWidgets('Site Photos screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Site Photos & Videos'), findsOneWidget);
  });
}