import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/apropos_page.dart';
import 'package:ma_boutique/home_page.dart';
import 'package:ma_boutique/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> ouvrirTiroir(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({'connecte': true, 'nom': 'Sara'});
  await tester.pumpWidget(const MaterialApp(home: HomePage()));
  await tester.pumpAndSettle();
  await tester.tap(find.byIcon(Icons.menu));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('drawer shows the name and the four entries', (tester) async {
    await ouvrirTiroir(tester);

    expect(find.text('Sara'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
    expect(find.text('Produits'), findsOneWidget);
    expect(find.text('À propos'), findsOneWidget);
    expect(find.text('Déconnexion'), findsOneWidget);
  });

  testWidgets('À propos closes the drawer and opens the page', (tester) async {
    await ouvrirTiroir(tester);

    await tester.tap(find.text('À propos'));
    await tester.pumpAndSettle();

    expect(find.byType(AproposPage), findsOneWidget);
    expect(find.byType(Drawer), findsNothing);
  });

  testWidgets('Déconnexion clears the memory and shows the login', (
    tester,
  ) async {
    await ouvrirTiroir(tester);

    await tester.tap(find.text('Déconnexion'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('connecte'), isNull);
    expect(prefs.getString('nom'), isNull);
  });
}
