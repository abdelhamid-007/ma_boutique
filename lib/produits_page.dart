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
          return ListView.builder(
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
                subtitle: Text('${produit['price']} USD'),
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
          );
        },
      ),
    );
  }
}
