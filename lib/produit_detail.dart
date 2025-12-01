import 'package:flutter/material.dart';
import 'data/base.dart';

class ProduitDetail extends StatelessWidget {
  final ProduitsTableData produit;

  const ProduitDetail({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(produit.nom)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              produit.nom,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('Prix: ${produit.prix.toStringAsFixed(2)}'),
            const SizedBox(height: 8),
            Text('Quantité: ${produit.quantite}'),
            const SizedBox(height: 16),
            Text(produit.description ?? 'Pas de description'),
          ],
        ),
      ),
    );
  }
}
