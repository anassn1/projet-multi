import 'package:flutter/material.dart';
import 'produit.dart';
import 'add_produit.dart';
import 'produit_detail.dart';

class ProduitsListPage extends StatefulWidget {
  const ProduitsListPage({super.key});

  @override
  State<ProduitsListPage> createState() => _ProduitsListPageState();
}

class _ProduitsListPageState extends State<ProduitsListPage> {
  final List<Produit> _produits = [
    Produit(
      libelle: 'PC Portable',
      description: 'PC pour le travail et les jeux.',
      prix: 9500,
      photo: 'assets/images/p1.png',
    ),
    Produit(
      libelle: 'Smartphone',
      description: 'Téléphone Android récent.',
      prix: 4200,
      photo: 'assets/images/p2.png',
    ),
  ];

  void _ajouterProduit(Produit p) {
    setState(() {
      _produits.add(p);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des produits'),
      ),
      body: ListView.builder(
        itemCount: _produits.length,
        itemBuilder: (context, index) {
          final produit = _produits[index];
          return ListTile(
            leading: Image.asset(
              produit.photo,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(produit.libelle),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProduitDetailPage(produit: produit),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final nouveau = await Navigator.push<Produit>(
            context,
            MaterialPageRoute(
              builder: (_) => const AddProduitPage(),
            ),
          );
          if (nouveau != null) {
            _ajouterProduit(nouveau);
          }
        },
      ),
    );
  }
}
