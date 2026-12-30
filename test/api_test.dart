import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:ma_boutique/api.dart';

void main() {
  test('chargerProduits returns the products list', () async {
    final client = MockClient((request) async {
      expect(request.url.toString(), urlProduits);
      return http.Response(
        jsonEncode({
          'products': [
            {'id': 1, 'title': 'Red Lipstick', 'price': 12.99, 'stock': 91},
            {'id': 2, 'title': 'Powder Canister', 'price': 15, 'stock': 5},
          ],
          'total': 2,
        }),
        200,
      );
    });

    final produits = await chargerProduits(client: client);

    expect(produits.length, 2);
    expect(produits[0]['title'], 'Red Lipstick');
    expect(produits[1]['price'], isA<num>());
  });

  test('chargerProduits throws on a server error', () async {
    final client = MockClient((request) async => http.Response('', 500));

    expect(chargerProduits(client: client), throwsException);
  });
}
