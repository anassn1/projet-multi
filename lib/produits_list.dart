import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'produit_box.dart';
import 'add_produit.dart';

class Produit {
  String nom;
  bool selected;

  Produit({required this.nom, this.selected = false});
}

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  final List<Produit> _produits = [
    Produit(nom: 'Produit 1'),
    Produit(nom: 'Produit 2'),
    Produit(nom: 'Produit 3'),
  ];

  final TextEditingController _controller = TextEditingController();

  void _onProduitChanged(int index, bool? value) {
    setState(() {
      _produits[index].selected = value ?? false;
    });
  }

  void _delProduit(int index) {
    setState(() {
      _produits.removeAt(index);
    });
  }

  void _showAddProduitDialog() {
    _controller.clear();
    showDialog(
      context: context,
      builder: (context) {
        return AddProduit(
          controller: _controller,
          onValider: () {
            if (_controller.text.trim().isEmpty) return;
            setState(() {
              _produits.add(Produit(nom: _controller.text.trim()));
            });
          },
        );
      },
    );
  }

  void _deleteSelected() {
    setState(() {
      _produits.removeWhere((p) => p.selected);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produits App'),
        actions: [
          IconButton(
            onPressed: _deleteSelected,
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Supprimer la sélection',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton.icon(
              onPressed: _showAddProduitDialog,
              icon: const Icon(Icons.add),
              label: const Text('Ajout d\'un produit'),
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: _produits.length,
              itemBuilder: (context, index) {
                final produit = _produits[index];
                return ProduitBox(
                  nomProduit: produit.nom,
                  selProduit: produit.selected,
                  onChanged: (value) => _onProduitChanged(index, value),
                  delProduit: () => _delProduit(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
