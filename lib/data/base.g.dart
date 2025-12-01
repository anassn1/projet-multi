// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base.dart';

// ignore_for_file: type=lint
class $ProduitsTableTable extends ProduitsTable
    with TableInfo<$ProduitsTableTable, ProduitsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProduitsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomMeta = const VerificationMeta('nom');
  @override
  late final GeneratedColumn<String> nom = GeneratedColumn<String>(
    'nom',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prixMeta = const VerificationMeta('prix');
  @override
  late final GeneratedColumn<double> prix = GeneratedColumn<double>(
    'prix',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantiteMeta = const VerificationMeta(
    'quantite',
  );
  @override
  late final GeneratedColumn<int> quantite = GeneratedColumn<int>(
    'quantite',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nom, prix, quantite, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'produits_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProduitsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nom')) {
      context.handle(
        _nomMeta,
        nom.isAcceptableOrUnknown(data['nom']!, _nomMeta),
      );
    } else if (isInserting) {
      context.missing(_nomMeta);
    }
    if (data.containsKey('prix')) {
      context.handle(
        _prixMeta,
        prix.isAcceptableOrUnknown(data['prix']!, _prixMeta),
      );
    } else if (isInserting) {
      context.missing(_prixMeta);
    }
    if (data.containsKey('quantite')) {
      context.handle(
        _quantiteMeta,
        quantite.isAcceptableOrUnknown(data['quantite']!, _quantiteMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProduitsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProduitsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nom'],
      )!,
      prix: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}prix'],
      )!,
      quantite: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantite'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $ProduitsTableTable createAlias(String alias) {
    return $ProduitsTableTable(attachedDatabase, alias);
  }
}

class ProduitsTableData extends DataClass
    implements Insertable<ProduitsTableData> {
  final int id;
  final String nom;
  final double prix;
  final int quantite;
  final String? description;
  const ProduitsTableData({
    required this.id,
    required this.nom,
    required this.prix,
    required this.quantite,
    this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nom'] = Variable<String>(nom);
    map['prix'] = Variable<double>(prix);
    map['quantite'] = Variable<int>(quantite);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  ProduitsTableCompanion toCompanion(bool nullToAbsent) {
    return ProduitsTableCompanion(
      id: Value(id),
      nom: Value(nom),
      prix: Value(prix),
      quantite: Value(quantite),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory ProduitsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProduitsTableData(
      id: serializer.fromJson<int>(json['id']),
      nom: serializer.fromJson<String>(json['nom']),
      prix: serializer.fromJson<double>(json['prix']),
      quantite: serializer.fromJson<int>(json['quantite']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nom': serializer.toJson<String>(nom),
      'prix': serializer.toJson<double>(prix),
      'quantite': serializer.toJson<int>(quantite),
      'description': serializer.toJson<String?>(description),
    };
  }

  ProduitsTableData copyWith({
    int? id,
    String? nom,
    double? prix,
    int? quantite,
    Value<String?> description = const Value.absent(),
  }) => ProduitsTableData(
    id: id ?? this.id,
    nom: nom ?? this.nom,
    prix: prix ?? this.prix,
    quantite: quantite ?? this.quantite,
    description: description.present ? description.value : this.description,
  );
  ProduitsTableData copyWithCompanion(ProduitsTableCompanion data) {
    return ProduitsTableData(
      id: data.id.present ? data.id.value : this.id,
      nom: data.nom.present ? data.nom.value : this.nom,
      prix: data.prix.present ? data.prix.value : this.prix,
      quantite: data.quantite.present ? data.quantite.value : this.quantite,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProduitsTableData(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('prix: $prix, ')
          ..write('quantite: $quantite, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nom, prix, quantite, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProduitsTableData &&
          other.id == this.id &&
          other.nom == this.nom &&
          other.prix == this.prix &&
          other.quantite == this.quantite &&
          other.description == this.description);
}

class ProduitsTableCompanion extends UpdateCompanion<ProduitsTableData> {
  final Value<int> id;
  final Value<String> nom;
  final Value<double> prix;
  final Value<int> quantite;
  final Value<String?> description;
  const ProduitsTableCompanion({
    this.id = const Value.absent(),
    this.nom = const Value.absent(),
    this.prix = const Value.absent(),
    this.quantite = const Value.absent(),
    this.description = const Value.absent(),
  });
  ProduitsTableCompanion.insert({
    this.id = const Value.absent(),
    required String nom,
    required double prix,
    this.quantite = const Value.absent(),
    this.description = const Value.absent(),
  }) : nom = Value(nom),
       prix = Value(prix);
  static Insertable<ProduitsTableData> custom({
    Expression<int>? id,
    Expression<String>? nom,
    Expression<double>? prix,
    Expression<int>? quantite,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nom != null) 'nom': nom,
      if (prix != null) 'prix': prix,
      if (quantite != null) 'quantite': quantite,
      if (description != null) 'description': description,
    });
  }

  ProduitsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? nom,
    Value<double>? prix,
    Value<int>? quantite,
    Value<String?>? description,
  }) {
    return ProduitsTableCompanion(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      prix: prix ?? this.prix,
      quantite: quantite ?? this.quantite,
      description: description ?? this.description,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nom.present) {
      map['nom'] = Variable<String>(nom.value);
    }
    if (prix.present) {
      map['prix'] = Variable<double>(prix.value);
    }
    if (quantite.present) {
      map['quantite'] = Variable<int>(quantite.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProduitsTableCompanion(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('prix: $prix, ')
          ..write('quantite: $quantite, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

abstract class _$ProduitsDatabase extends GeneratedDatabase {
  _$ProduitsDatabase(QueryExecutor e) : super(e);
  $ProduitsDatabaseManager get managers => $ProduitsDatabaseManager(this);
  late final $ProduitsTableTable produitsTable = $ProduitsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [produitsTable];
}

typedef $$ProduitsTableTableCreateCompanionBuilder =
    ProduitsTableCompanion Function({
      Value<int> id,
      required String nom,
      required double prix,
      Value<int> quantite,
      Value<String?> description,
    });
typedef $$ProduitsTableTableUpdateCompanionBuilder =
    ProduitsTableCompanion Function({
      Value<int> id,
      Value<String> nom,
      Value<double> prix,
      Value<int> quantite,
      Value<String?> description,
    });

class $$ProduitsTableTableFilterComposer
    extends Composer<_$ProduitsDatabase, $ProduitsTableTable> {
  $$ProduitsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get prix => $composableBuilder(
    column: $table.prix,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantite => $composableBuilder(
    column: $table.quantite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProduitsTableTableOrderingComposer
    extends Composer<_$ProduitsDatabase, $ProduitsTableTable> {
  $$ProduitsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get prix => $composableBuilder(
    column: $table.prix,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantite => $composableBuilder(
    column: $table.quantite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProduitsTableTableAnnotationComposer
    extends Composer<_$ProduitsDatabase, $ProduitsTableTable> {
  $$ProduitsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nom =>
      $composableBuilder(column: $table.nom, builder: (column) => column);

  GeneratedColumn<double> get prix =>
      $composableBuilder(column: $table.prix, builder: (column) => column);

  GeneratedColumn<int> get quantite =>
      $composableBuilder(column: $table.quantite, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$ProduitsTableTableTableManager
    extends
        RootTableManager<
          _$ProduitsDatabase,
          $ProduitsTableTable,
          ProduitsTableData,
          $$ProduitsTableTableFilterComposer,
          $$ProduitsTableTableOrderingComposer,
          $$ProduitsTableTableAnnotationComposer,
          $$ProduitsTableTableCreateCompanionBuilder,
          $$ProduitsTableTableUpdateCompanionBuilder,
          (
            ProduitsTableData,
            BaseReferences<
              _$ProduitsDatabase,
              $ProduitsTableTable,
              ProduitsTableData
            >,
          ),
          ProduitsTableData,
          PrefetchHooks Function()
        > {
  $$ProduitsTableTableTableManager(
    _$ProduitsDatabase db,
    $ProduitsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProduitsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProduitsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProduitsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nom = const Value.absent(),
                Value<double> prix = const Value.absent(),
                Value<int> quantite = const Value.absent(),
                Value<String?> description = const Value.absent(),
              }) => ProduitsTableCompanion(
                id: id,
                nom: nom,
                prix: prix,
                quantite: quantite,
                description: description,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nom,
                required double prix,
                Value<int> quantite = const Value.absent(),
                Value<String?> description = const Value.absent(),
              }) => ProduitsTableCompanion.insert(
                id: id,
                nom: nom,
                prix: prix,
                quantite: quantite,
                description: description,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProduitsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ProduitsDatabase,
      $ProduitsTableTable,
      ProduitsTableData,
      $$ProduitsTableTableFilterComposer,
      $$ProduitsTableTableOrderingComposer,
      $$ProduitsTableTableAnnotationComposer,
      $$ProduitsTableTableCreateCompanionBuilder,
      $$ProduitsTableTableUpdateCompanionBuilder,
      (
        ProduitsTableData,
        BaseReferences<
          _$ProduitsDatabase,
          $ProduitsTableTable,
          ProduitsTableData
        >,
      ),
      ProduitsTableData,
      PrefetchHooks Function()
    >;

class $ProduitsDatabaseManager {
  final _$ProduitsDatabase _db;
  $ProduitsDatabaseManager(this._db);
  $$ProduitsTableTableTableManager get produitsTable =>
      $$ProduitsTableTableTableManager(_db, _db.produitsTable);
}
