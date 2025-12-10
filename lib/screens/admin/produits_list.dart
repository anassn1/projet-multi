import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/produit_service.dart';
import '../../widgets/produit_box.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ProduitService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produits App',
      initialRoute: '/admin',
      routes: {
        '/admin': (context) => const AdminHomeScreen(),
        '/admin/produits': (context) => const ProduitsListAdminScreen(),
        '/admin/add_produit': (context) => const AddProduitScreen(),
      },
    );
  }
}
