import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';          // <-- important
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'base.g.dart';

class ProduitsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text().withLength(min: 1, max: 100)();
  RealColumn get prix => real()();
  IntColumn get quantite => integer().withDefault(const Constant(0))();
  TextColumn get description => text().nullable()();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = p.join(dir.path, 'produits.sqlite');
    final file = File(path);
    return NativeDatabase(file);             // <-- plus de FlutterQueryExecutor
  });
}

@DriftDatabase(tables: [ProduitsTable])
class ProduitsDatabase extends _$ProduitsDatabase {
  ProduitsDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}
