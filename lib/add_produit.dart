import 'package:flutter/material.dart';

class AddProduit extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onValider;

  const AddProduit({
    super.key,
    required this.controller,
    required this.onValider,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ajouter un produit'),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(
          labelText: 'Nom du produit',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // annuler
          },
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () {
            onValider();
            Navigator.of(context).pop(); // fermer après ajout
          },
          child: const Text('Ajouter'),
        ),
      ],
    );
  }
}
