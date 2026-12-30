import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/home_page.dart';
import 'package:ma_boutique/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('HomePage greets the saved user', (tester) async {
    SharedPreferences.setMockInitialValues({'nom': 'Sara'});

    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('Ma Boutique'), findsOneWidget);
    expect(find.text('Bonjour, Sara !'), findsOneWidget);
    expect(find.text('Voir les produits'), findsOneWidget);
  });

  testWidgets('login saves the name and opens the home page', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    await tester.enterText(find.byType(TextField).first, 'Sara');
    await tester.enterText(find.byType(TextField).last, 'secret');
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();

    expect(find.text('Bonjour, Sara !'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('connecte'), isTrue);
    expect(prefs.getString('nom'), 'Sara');
  });
}
