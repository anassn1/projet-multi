import 'package:flutter/foundation.dart';

import '../dao/produit_dao.dart';
import '../data/produit.dart';

/// Service qui encapsule la logique métier autour des produits
/// et utilise ProduitDao pour parler à SQLite.
class ProduitService with ChangeNotifier {
  final ProduitDao _dao = ProduitDao.instance;

  List<Produit> _produits = [];
  List<Produit> get produits => List.unmodifiable(_produits);

  List<Produit> _favoris = [];
  List<Produit> get favoris => List.unmodifiable(_favoris);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadProduits() async {
    _isLoading = true;
    notifyListeners();

    _produits = await _dao.getAllProduits();
    _favoris = _produits.where((p) => p.isFavori).toList();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> ajouterProduit({
    required String nom,
    required String description,
    required double prix,
  }) async {
    final produit = Produit(
      nom: nom,
      description: description,
      prix: prix,
    );

    final id = await _dao.insertProduit(produit);
    _produits.insert(
      0,
      produit.copyWith(id: id),
    );
    notifyListeners();
  }

  Future<void> supprimerProduit(int id) async {
    await _dao.deleteProduit(id);
    _produits.removeWhere((p) => p.id == id);
    _favoris.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  Future<void> modifierProduit(Produit produit) async {
    await _dao.updateProduit(produit);
    final index = _produits.indexWhere((p) => p.id == produit.id);
    if (index != -1) {
      _produits[index] = produit;
    }
    _favoris = _produits.where((p) => p.isFavori).toList();
    notifyListeners();
  }

  Future<void> toggleFavori(Produit produit) async {
    await _dao.toggleFavori(produit);
    final index = _produits.indexWhere((p) => p.id == produit.id);
    if (index != -1) {
      final updated = produit.copyWith(isFavori: !produit.isFavori);
      _produits[index] = updated;
    }
    _favoris = _produits.where((p) => p.isFavori).toList();
    notifyListeners();
  }

  Future<void> rechargerFavorisDepuisDb() async {
    _favoris = await _dao.getFavoris();
    notifyListeners();
  }
}
