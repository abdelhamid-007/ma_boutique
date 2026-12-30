import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/apropos_page.dart';

void main() {
  testWidgets('AproposPage shows title, avatar and group', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AproposPage()));

    expect(find.text('À propos'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);
    expect(find.text('Groupe A'), findsOneWidget);
  });
}
