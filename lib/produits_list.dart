import 'package:flutter/material.dart';
import 'dao/produit_dao.dart';
import 'data/base.dart';
import 'add_produit.dart';
import 'produit_box.dart';
import 'produit_detail.dart';

class ProduitsList extends StatelessWidget {
  final ProduitDAO produitDAO;

  const ProduitsList({super.key, required this.produitDAO});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des produits')),
      body: StreamBuilder<List<ProduitsTableData>>(
        stream: produitDAO.watchAllProduits(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final produits = snapshot.data ?? [];

          if (produits.isEmpty) {
            return const Center(child: Text('Aucun produit'));
          }

          return ListView.builder(
            itemCount: produits.length,
            itemBuilder: (context, index) {
              final p = produits[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProduitDetail(produit: p),
                    ),
                  );
                },
                child: ProduitBox(produit: p),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddProduit(produitDAO: produitDAO),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
