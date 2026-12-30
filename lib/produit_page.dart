import 'package:flutter/material.dart';

class ProduitPage extends StatefulWidget {
  final String titre;
  final num prix; // peut être un entier ou un nombre à virgule
  final String image;
  final int stock;

  const ProduitPage({
    super.key,
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
  });

  @override
  State<ProduitPage> createState() => _ProduitPageState();
}

class _ProduitPageState extends State<ProduitPage> {
  // La quantité et le total arrivent à l'étape suivante (E5b).

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produit')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.network(
                widget.image,
                width: 220,
                height: 220,
                webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                errorBuilder: (context, error, stack) =>
                    const Icon(Icons.image_not_supported, size: 120),
              ),
              const SizedBox(height: 16),
              Text(
                widget.titre,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${widget.prix} USD',
                style: const TextStyle(fontSize: 18, color: Colors.green),
              ),
              const SizedBox(height: 4),
              Text(
                'Stock : ${widget.stock}',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
