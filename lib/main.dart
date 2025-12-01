import 'package:flutter/material.dart';
import 'data/base.dart';
import 'dao/produit_dao.dart';
import 'produits_list.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = ProduitsDatabase();
  final produitDAO = ProduitDAO(db);

  runApp(ProduitsApp(produitDAO: produitDAO));
}

class ProduitsApp extends StatelessWidget {
  final ProduitDAO produitDAO;

  const ProduitsApp({super.key, required this.produitDAO});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produits',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ProduitsList(produitDAO: produitDAO),
    );
  }
}
