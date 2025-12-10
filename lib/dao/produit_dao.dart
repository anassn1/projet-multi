import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../data/produit.dart';

class ProduitDao {
  // Singleton
  static final ProduitDao instance = ProduitDao._internal();
  ProduitDao._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'produits.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(Produit.createTableQuery);
      },
    );
  }

  // INSERT
  Future<int> insertProduit(Produit produit) async {
    final db = await database;
    return await db.insert(
      Produit.tableName,
      produit.toMap()..remove('id'),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // SELECT ALL
  Future<List<Produit>> getAllProduits() async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query(Produit.tableName, orderBy: 'id DESC');
    return maps.map((m) => Produit.fromMap(m)).toList();
  }

  // SELECT FAVORIS
  Future<List<Produit>> getFavoris() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      Produit.tableName,
      where: 'is_favori = ?',
      whereArgs: [1],
      orderBy: 'id DESC',
    );
    return maps.map((m) => Produit.fromMap(m)).toList();
  }

  // UPDATE PRODUIT (sans changer l'id)
  Future<int> updateProduit(Produit produit) async {
    if (produit.id == null) {
      throw ArgumentError('updateProduit nécessite un id non null');
    }
    final db = await database;
    return await db.update(
      Produit.tableName,
      produit.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [produit.id],
    );
  }

  // SUPPRESSION PAR ID
  Future<int> deleteProduit(int id) async {
    final db = await database;
    return await db.delete(
      Produit.tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // TOGGLE FAVORI
  Future<int> toggleFavori(Produit produit) async {
    final updated = produit.copyWith(isFavori: !produit.isFavori);
    return updateProduit(updated);
  }

  // SUPPRIMER TOUS LES PRODUITS (utile pour debug)
  Future<int> clearAll() async {
    final db = await database;
    return await db.delete(Produit.tableName);
  }

  // FERMER LA DB (optionnel)
  Future<void> close() async {
    final db = _db;
    if (db != null) {
      await db.close();
      _db = null;
    }
  }
}
