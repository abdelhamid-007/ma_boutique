import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/home_page.dart';
import 'package:ma_boutique/login_page.dart';
import 'package:ma_boutique/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('not connected: the app opens on the login page', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MaBoutiqueApp(connecte: false));
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(HomePage), findsNothing);
  });

  testWidgets('connected: the app opens on the home page', (tester) async {
    SharedPreferences.setMockInitialValues({'connecte': true, 'nom': 'Sara'});

    await tester.pumpWidget(const MaBoutiqueApp(connecte: true));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('Bonjour, Sara !'), findsOneWidget);
  });

  testWidgets('login then restart keeps the user connected', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MaBoutiqueApp(connecte: false));
    await tester.enterText(find.byType(TextField).first, 'Sara');
    await tester.enterText(find.byType(TextField).last, 'secret');
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();

    // « Redémarrage » : on relit la mémoire comme le fait main().
    final prefs = await SharedPreferences.getInstance();
    final connecte = prefs.getBool('connecte') ?? false;
    await tester.pumpWidget(MaBoutiqueApp(connecte: connecte));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
  });
}
