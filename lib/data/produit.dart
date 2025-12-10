import 'package:flutter/foundation.dart';

/// Modèle représentant un produit stocké en SQLite.
class Produit {
  final int? id; // null tant que non inséré en base
  final String nom;
  final String description;
  final double prix;
  final bool isFavori;

  Produit({
    this.id,
    required this.nom,
    required this.description,
    required this.prix,
    this.isFavori = false,
  });

  /// Copie immuable avec modifications (utile pour toggle favori, update, etc.)
  Produit copyWith({
    int? id,
    String? nom,
    String? description,
    double? prix,
    bool? isFavori,
  }) {
    return Produit(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      description: description ?? this.description,
      prix: prix ?? this.prix,
      isFavori: isFavori ?? this.isFavori,
    );
  }

  /// Conversion en Map pour SQLite (colonnes de la table `produits`).
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
      'prix': prix,
      'is_favori': isFavori ? 1 : 0,
    };
  }

  /// Construction depuis un Map (résultat d'une requête SQLite).
  factory Produit.fromMap(Map<String, dynamic> map) {
    return Produit(
      id: map['id'] as int?,
      nom: map['nom'] as String? ?? '',
      description: map['description'] as String? ?? '',
      prix: (map['prix'] is int)
          ? (map['prix'] as int).toDouble()
          : (map['prix'] as num?)?.toDouble() ?? 0.0,
      isFavori: (map['is_favori'] ?? 0) == 1,
    );
  }

  @override
  String toString() {
    return 'Produit(id: $id, nom: $nom, prix: $prix, isFavori: $isFavori)';
  }

  /// Nom de la table SQLite (pratique pour centraliser).
  static const String tableName = 'produits';

  /// Requête SQL de création de la table (à utiliser dans ton DAO / DatabaseHelper).
  static const String createTableQuery = '''
    CREATE TABLE $tableName(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nom TEXT NOT NULL,
      description TEXT NOT NULL,
      prix REAL NOT NULL,
      is_favori INTEGER NOT NULL DEFAULT 0
    )
  ''';
}
