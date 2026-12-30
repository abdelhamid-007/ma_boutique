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

  testWidgets('shows the rating with a star when available', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ProduitsPage(
          chargeur: () async => [
            {
              'title': 'Red Lipstick',
              'price': 12.99,
              'rating': 4.5,
              'thumbnail': 'https://example.com/a.png',
            },
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.star), findsOneWidget);
    expect(find.text(' 4.5'), findsOneWidget);
  });

  testWidgets('pulling the list down reloads the products', (tester) async {
    var appels = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: ProduitsPage(
          chargeur: () async {
            appels++;
            return [
              {
                'title': 'Produit $appels',
                'price': 10,
                'thumbnail': 'https://example.com/a.png',
              },
            ];
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Produit 1'), findsOneWidget);

    await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();

    expect(appels, 2);
    expect(find.text('Produit 2'), findsOneWidget);
  });
}
