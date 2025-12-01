import 'package:flutter/material.dart';
import 'package:drift/drift.dart' show Value;        // <-- ajouter ça
import 'dao/produit_dao.dart';
import 'data/base.dart';

class AddProduit extends StatefulWidget {
  final ProduitDAO produitDAO;

  const AddProduit({super.key, required this.produitDAO});

  @override
  State<AddProduit> createState() => _AddProduitState();
}

class _AddProduitState extends State<AddProduit> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _prixController = TextEditingController();
  final _quantiteController = TextEditingController(text: '0');
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    _prixController.dispose();
    _quantiteController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      final produit = ProduitsTableCompanion(
        nom: Value(_nomController.text),
        prix: Value(double.parse(_prixController.text)),
        quantite: Value(int.parse(_quantiteController.text)),
        description: Value(
          _descriptionController.text.isEmpty
              ? null
              : _descriptionController.text,
        ),
      );

      await widget.produitDAO.insertProduit(produit);
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un produit')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // tes TextFormField comme avant…
            ],
          ),
        ),
      ),
    );
  }
}
