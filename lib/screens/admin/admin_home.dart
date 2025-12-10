import 'package:flutter/material.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Espace administrateur'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('Liste des produits'),
            subtitle: const Text('Afficher, gérer et supprimer les produits'),
            onTap: () => Navigator.pushNamed(
              context,
              '/admin/produits',
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text('Ajouter un produit'),
            subtitle: const Text('Créer un nouveau produit'),
            onTap: () => Navigator.pushNamed(
              context,
              '/admin/add_produit',
            ),
          ),
        ],
      ),
    );
  }
}
