import 'package:flutter/material.dart';

import 'api.dart';
import 'produit_page.dart';

class ProduitsPage extends StatefulWidget {
  // `chargeur` sert aux tests ; dans l'application, c'est chargerProduits.
  final Future<List<dynamic>> Function() chargeur;

  const ProduitsPage({super.key, this.chargeur = chargerProduits});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  late Future<List<dynamic>> produits;

  @override
  void initState() {
    super.initState();
    // Le téléchargement est lancé une seule fois, pas dans build.
    produits = widget.chargeur();
  }

  // Bonus : tirer la liste vers le bas relance le téléchargement.
  Future<void> recharger() async {
    try {
      final liste = await widget.chargeur();
      if (!mounted) return;
      setState(() {
        produits = Future.value(liste);
      });
    } catch (_) {
      // En cas d'erreur, on garde l'ancienne liste.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: FutureBuilder<List<dynamic>>(
        future: produits,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(
              child: Text('Erreur : impossible de charger les produits'),
            );
          }
          final liste = snapshot.data!;
          return RefreshIndicator(
            onRefresh: recharger,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: liste.length,
              itemBuilder: (context, index) {
                final produit = liste[index];
                return ListTile(
                  leading: Image.network(
                    produit['thumbnail'],
                    width: 56,
                    webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                    errorBuilder: (context, error, stack) =>
                        const Icon(Icons.image_not_supported, size: 56),
                  ),
                  title: Text(produit['title']),
                  subtitle: Row(
                    children: [
                      Text('${produit['price']} USD'),
                      if (produit['rating'] != null) ...[
                        const SizedBox(width: 12),
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                        Text(' ${produit['rating']}'),
                      ],
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProduitPage(
                          titre: produit['title'],
                          prix: produit['price'],
                          image: produit['thumbnail'],
                          stock: produit['stock'],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
