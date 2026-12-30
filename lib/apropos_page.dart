import 'package:flutter/material.dart';

// E3 : page sans etat, donc un StatelessWidget.
class AproposPage extends StatelessWidget {
  const AproposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/avatar.png'),
            ),
            SizedBox(height: 16),
            // TODO: remplacez par votre nom, prenom et groupe
            Text(
              'Prénom Nom',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text('Groupe A'),
          ],
        ),
      ),
    );
  }
}
