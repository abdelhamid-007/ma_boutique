import 'dart:convert';

import 'package:http/http.dart' as http;

const urlProduits = 'https://dummyjson.com/products?limit=20';

// E4 : télécharge les produits et renvoie la liste « products ».
// Le paramètre `client` sert uniquement aux tests (faux serveur).
Future<List<dynamic>> chargerProduits({http.Client? client}) async {
  final c = client ?? http.Client();
  try {
    final reponse = await c.get(Uri.parse(urlProduits));
    if (reponse.statusCode != 200) {
      throw Exception('Erreur serveur : ${reponse.statusCode}');
    }
    final donnees = jsonDecode(reponse.body);
    return donnees['products'];
  } finally {
    c.close();
  }
}
