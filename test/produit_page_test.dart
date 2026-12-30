import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/produit_page.dart';
import 'package:ma_boutique/produits_page.dart';

void main() {
  testWidgets('ProduitPage shows title, price and stock', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ProduitPage(
          titre: 'Red Lipstick',
          prix: 12.99,
          image: 'https://example.com/a.png',
          stock: 91,
        ),
      ),
    );

    expect(find.text('Produit'), findsOneWidget);
    expect(find.text('Red Lipstick'), findsOneWidget);
    expect(find.text('12.99 USD'), findsOneWidget);
    expect(find.text('Stock : 91'), findsOneWidget);
  });

  testWidgets('accepts an integer price', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ProduitPage(
          titre: 'Powder Canister',
          prix: 15,
          image: 'https://example.com/b.png',
          stock: 5,
        ),
      ),
    );

    expect(find.text('15 USD'), findsOneWidget);
  });

  testWidgets('tapping a product opens its detail page', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ProduitsPage(
          chargeur: () async => [
            {
              'title': 'Red Lipstick',
              'price': 12.99,
              'stock': 91,
              'thumbnail': 'https://example.com/a.png',
            },
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Red Lipstick'));
    await tester.pumpAndSettle();

    expect(find.byType(ProduitPage), findsOneWidget);
    expect(find.text('Stock : 91'), findsOneWidget);
  });
}
