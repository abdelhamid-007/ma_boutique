import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/produit_page.dart';

Future<void> ouvrir(WidgetTester tester, {int stock = 91, num prix = 12.99}) {
  return tester.pumpWidget(
    MaterialApp(
      home: ProduitPage(
        titre: 'Red Lipstick',
        prix: prix,
        image: 'https://example.com/a.png',
        stock: stock,
      ),
    ),
  );
}

void main() {
  testWidgets('quantity starts at 1 with the matching total', (tester) async {
    await ouvrir(tester);

    expect(find.text('1'), findsOneWidget);
    expect(find.text('Total : 12.99 USD'), findsOneWidget);
  });

  testWidgets('two taps on + give 3 and a total of 38.97', (tester) async {
    await ouvrir(tester);

    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('3'), findsOneWidget);
    expect(find.text('Total : 38.97 USD'), findsOneWidget);
  });

  testWidgets('quantity never goes below 1', (tester) async {
    await ouvrir(tester);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('quantity never goes above the stock', (tester) async {
    await ouvrir(tester, stock: 2);

    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('2'), findsOneWidget);
    expect(find.text('Total : 25.98 USD'), findsOneWidget);
  });

  testWidgets('an integer price gives two decimals', (tester) async {
    await ouvrir(tester, prix: 15);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Total : 30.00 USD'), findsOneWidget);
  });

  testWidgets('add to cart shows the SnackBar', (tester) async {
    await ouvrir(tester);

    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.tap(find.text('Ajouter au panier'));
    await tester.pump();

    expect(find.text('3 × Red Lipstick ajouté(s) au panier'), findsOneWidget);
  });
}
