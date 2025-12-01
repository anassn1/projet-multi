import 'package:flutter/material.dart';
import 'produit.dart';

class AddProduitPage extends StatefulWidget {
  const AddProduitPage({super.key});

  @override
  State<AddProduitPage> createState() => _AddProduitPageState();
}

class _AddProduitPageState extends State<AddProduitPage> {
  final _formKey = GlobalKey<FormState>();
  final _libelleCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  final _prixCtrl = TextEditingController();
  final _photoCtrl = TextEditingController(text: 'assets/images/p1.png');

  @override
  void dispose() {
    _libelleCtrl.dispose();
    _descriptionCtrl.dispose();
    _prixCtrl.dispose();
    _photoCtrl.dispose();
    super.dispose();
  }

  void _valider() {
    if (_formKey.currentState!.validate()) {
      final p = Produit(
        libelle: _libelleCtrl.text,
        description: _descriptionCtrl.text,
        prix: double.tryParse(_prixCtrl.text) ?? 0,
        photo: _photoCtrl.text,
      );
      Navigator.pop(context, p);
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
              TextFormField(
                controller: _libelleCtrl,
                decoration: const InputDecoration(labelText: 'Libellé'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Obligatoire' : null,
              ),
              TextFormField(
                controller: _descriptionCtrl,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Obligatoire' : null,
              ),
              TextFormField(
                controller: _prixCtrl,
                decoration: const InputDecoration(labelText: 'Prix'),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Obligatoire' : null,
              ),
              TextFormField(
                controller: _photoCtrl,
                decoration:
                    const InputDecoration(labelText: 'Chemin de la photo'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _valider,
                child: const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
