import 'package:flutter/material.dart';
import 'produit.dart';

class ProduitDetailPage extends StatelessWidget {
  final Produit produit;

  const ProduitDetailPage({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(produit.libelle)),
      body: Padding
        (padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                produit.photo,
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              produit.libelle,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(produit.description),
            const SizedBox(height: 8),
            Text('Prix : ${produit.prix.toStringAsFixed(2)} DH'),
          ],
        ),
      ),
    );
  }
}
