import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'my_drawer.dart';
import 'produits_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String nom = '';

  @override
  void initState() {
    super.initState();
    chargerNom();
  }

  // Lit le nom gardé en mémoire (E6).
  Future<void> chargerNom() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nom = prefs.getString('nom') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma Boutique')),
      drawer: MyDrawer(nom: nom),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/logo.png', width: 100),
            const SizedBox(height: 16),
            Text(
              'Bonjour, $nom !',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text('Découvrez nos produits'),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightGreen,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProduitsPage()),
                );
              },
              child: const Text('Voir les produits'),
            ),
          ],
        ),
      ),
    );
  }
}
