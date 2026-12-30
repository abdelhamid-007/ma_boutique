import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/login_page.dart';

void main() {
  testWidgets('LoginPage shows two fields and a button', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('Se connecter'), findsOneWidget);
  });

  testWidgets('password field hides its text', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    final champs = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(champs[0].obscureText, isFalse);
    expect(champs[1].obscureText, isTrue);
  });
}
