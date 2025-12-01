import 'package:drift/drift.dart';
import '../data/base.dart';

part 'produit_dao.g.dart';

@DriftAccessor(tables: [ProduitsTable])
class ProduitDAO extends DatabaseAccessor<ProduitsDatabase>
    with _$ProduitDAOMixin {
  ProduitDAO(ProduitsDatabase db) : super(db);

  Stream<List<ProduitsTableData>> watchAllProduits() =>
      select(produitsTable).watch();

  Future<List<ProduitsTableData>> getAllProduits() =>
      select(produitsTable).get();

  Future<int> insertProduit(ProduitsTableCompanion produit) =>
      into(produitsTable).insert(produit);

  Future<bool> updateProduit(ProduitsTableData produit) =>
      update(produitsTable).replace(produit);

  Future<int> deleteProduit(ProduitsTableData produit) =>
      delete(produitsTable).delete(produit);
}
