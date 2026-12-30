import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_page.dart';
import 'login_page.dart';

Future<void> main() async {
  // Nécessaire avant d'utiliser un plugin (shared_preferences) dans main().
  WidgetsFlutterBinding.ensureInitialized();

  // E6 : au lancement, on lit la mémoire pour choisir la première page.
  final prefs = await SharedPreferences.getInstance();
  final connecte = prefs.getBool('connecte') ?? false;

  runApp(MaBoutiqueApp(connecte: connecte));
}

class MaBoutiqueApp extends StatelessWidget {
  final bool connecte;

  const MaBoutiqueApp({super.key, required this.connecte});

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
      // Connecté : accueil. Sinon : connexion.
      home: connecte ? const HomePage() : const LoginPage(),
    );
  }
}
