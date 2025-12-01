import 'package:flutter/material.dart';
import 'produits_list.dart';

void main() {
  runApp(const ProduitsApp());
}

class ProduitsApp extends StatelessWidget {
  const ProduitsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ProduitsApp',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProduitsListPage(),
    );
  }
}
