import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/produits_page.dart';

void main() {
  testWidgets('shows a spinner while loading', (tester) async {
    final completer = Completer<List<dynamic>>();
    await tester.pumpWidget(
      MaterialApp(home: ProduitsPage(chargeur: () => completer.future)),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows an error message when loading fails', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ProduitsPage(chargeur: () async => throw Exception('boom')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Erreur'), findsOneWidget);
  });

  testWidgets('shows title and price of each product', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ProduitsPage(
          chargeur: () async => [
            {
              'title': 'Red Lipstick',
              'price': 12.99,
              'thumbnail': 'https://example.com/a.png',
            },
            {
              'title': 'Powder Canister',
              'price': 15,
              'thumbnail': 'https://example.com/b.png',
            },
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Red Lipstick'), findsOneWidget);
    expect(find.text('12.99 USD'), findsOneWidget);
    expect(find.text('Powder Canister'), findsOneWidget);
    expect(find.text('15 USD'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(2));
  });
}
