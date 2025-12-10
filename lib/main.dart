import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart' as ui_auth;

// imports Drift / DAO
import 'data/base.dart';          // au lieu de data/database.dart
import 'dao/produit_dao.dart';    // OK
    // contient ProduitDAO

import 'login_ecran.dart';

late final AppDatabase db;
late final ProduitDAO produitDao;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  ui_auth.FirebaseUIAuth.configureProviders([
    ui_auth.EmailAuthProvider(),
  ]);

  db = AppDatabase();          // adapte au nom réel de ta DB Drift
  produitDao = ProduitDAO(db); // adapte au constructeur réel

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produits App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: LoginEcran(produitDAO: produitDao),
    );
  }
}
