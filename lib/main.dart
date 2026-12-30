import 'package:flutter/material.dart';

import 'apropos_page.dart';

void main() {
  runApp(const MaBoutiqueApp());
}

class MaBoutiqueApp extends StatelessWidget {
  const MaBoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.lightGreen,
          foregroundColor: Colors.white,
        ),
      ),
      // Temporaire : sera remplace par la logique de connexion (E6).
      home: const AproposPage(),
    );
  }
}
