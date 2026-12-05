/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: no_leading_underscores_for_library_prefixes
// ignore_for_file: unnecessary_null_comparison

import 'package:serverpod/serverpod.dart' as _i1;
import '../greetings/rechercher_produit.dart' as _i2;
import '../greetings/pharmacie.dart' as _i3;
import 'package:sante_proximite_server/src/generated/protocol.dart' as _i4;

abstract class Stock implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Stock._({
    this.id,
    required this.nomProduit,
    required this.quantite,
    required this.prix,
    required this.disponibilite,
    required this.rechercheProduitId,
    this.rechercheProduit,
    this.pharmacieId,
    this.pharmacie,
  });

  factory Stock({
    int? id,
    required String nomProduit,
    required int quantite,
    required double prix,
    required bool disponibilite,
    required int rechercheProduitId,
    _i2.RechercherProduit? rechercheProduit,
    int? pharmacieId,
    _i3.Pharmacie? pharmacie,
  }) = _StockImpl;

  factory Stock.fromJson(Map<String, dynamic> jsonSerialization) {
    return Stock(
      id: jsonSerialization['id'] as int?,
      nomProduit: jsonSerialization['nomProduit'] as String,
      quantite: jsonSerialization['quantite'] as int,
      prix: (jsonSerialization['prix'] as num).toDouble(),
      disponibilite: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['disponibilite'],
      ),
      rechercheProduitId: jsonSerialization['rechercheProduitId'] as int,
      rechercheProduit: jsonSerialization['rechercheProduit'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.RechercherProduit>(
              jsonSerialization['rechercheProduit'],
            ),
      pharmacieId: jsonSerialization['pharmacieId'] as int?,
      pharmacie: jsonSerialization['pharmacie'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.Pharmacie>(
              jsonSerialization['pharmacie'],
            ),
    );
  }

  static final t = StockTable();

  static const db = StockRepository._();

  @override
  int? id;

  String nomProduit;

  int quantite;

  double prix;

  bool disponibilite;

  int rechercheProduitId;

  _i2.RechercherProduit? rechercheProduit;

  int? pharmacieId;

  _i3.Pharmacie? pharmacie;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Stock]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Stock copyWith({
    int? id,
    String? nomProduit,
    int? quantite,
    double? prix,
    bool? disponibilite,
    int? rechercheProduitId,
    _i2.RechercherProduit? rechercheProduit,
    int? pharmacieId,
    _i3.Pharmacie? pharmacie,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Stock',
      if (id != null) 'id': id,
      'nomProduit': nomProduit,
      'quantite': quantite,
      'prix': prix,
      'disponibilite': disponibilite,
      'rechercheProduitId': rechercheProduitId,
      if (rechercheProduit != null)
        'rechercheProduit': rechercheProduit?.toJson(),
      if (pharmacieId != null) 'pharmacieId': pharmacieId,
      if (pharmacie != null) 'pharmacie': pharmacie?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Stock',
      if (id != null) 'id': id,
      'nomProduit': nomProduit,
      'quantite': quantite,
      'prix': prix,
      'disponibilite': disponibilite,
      'rechercheProduitId': rechercheProduitId,
      if (rechercheProduit != null)
        'rechercheProduit': rechercheProduit?.toJsonForProtocol(),
      if (pharmacieId != null) 'pharmacieId': pharmacieId,
      if (pharmacie != null) 'pharmacie': pharmacie?.toJsonForProtocol(),
    };
  }

  static StockInclude include({
    _i2.RechercherProduitInclude? rechercheProduit,
    _i3.PharmacieInclude? pharmacie,
  }) {
    return StockInclude._(
      rechercheProduit: rechercheProduit,
      pharmacie: pharmacie,
    );
  }

  static StockIncludeList includeList({
    _i1.WhereExpressionBuilder<StockTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StockTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StockTable>? orderByList,
    StockInclude? include,
  }) {
    return StockIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Stock.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Stock.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StockImpl extends Stock {
  _StockImpl({
    int? id,
    required String nomProduit,
    required int quantite,
    required double prix,
    required bool disponibilite,
    required int rechercheProduitId,
    _i2.RechercherProduit? rechercheProduit,
    int? pharmacieId,
    _i3.Pharmacie? pharmacie,
  }) : super._(
         id: id,
         nomProduit: nomProduit,
         quantite: quantite,
         prix: prix,
         disponibilite: disponibilite,
         rechercheProduitId: rechercheProduitId,
         rechercheProduit: rechercheProduit,
         pharmacieId: pharmacieId,
         pharmacie: pharmacie,
       );

  /// Returns a shallow copy of this [Stock]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Stock copyWith({
    Object? id = _Undefined,
    String? nomProduit,
    int? quantite,
    double? prix,
    bool? disponibilite,
    int? rechercheProduitId,
    Object? rechercheProduit = _Undefined,
    Object? pharmacieId = _Undefined,
    Object? pharmacie = _Undefined,
  }) {
    return Stock(
      id: id is int? ? id : this.id,
      nomProduit: nomProduit ?? this.nomProduit,
      quantite: quantite ?? this.quantite,
      prix: prix ?? this.prix,
      disponibilite: disponibilite ?? this.disponibilite,
      rechercheProduitId: rechercheProduitId ?? this.rechercheProduitId,
      rechercheProduit: rechercheProduit is _i2.RechercherProduit?
          ? rechercheProduit
          : this.rechercheProduit?.copyWith(),
      pharmacieId: pharmacieId is int? ? pharmacieId : this.pharmacieId,
      pharmacie: pharmacie is _i3.Pharmacie?
          ? pharmacie
          : this.pharmacie?.copyWith(),
    );
  }
}

class StockUpdateTable extends _i1.UpdateTable<StockTable> {
  StockUpdateTable(super.table);

  _i1.ColumnValue<String, String> nomProduit(String value) => _i1.ColumnValue(
    table.nomProduit,
    value,
  );

  _i1.ColumnValue<int, int> quantite(int value) => _i1.ColumnValue(
    table.quantite,
    value,
  );

  _i1.ColumnValue<double, double> prix(double value) => _i1.ColumnValue(
    table.prix,
    value,
  );

  _i1.ColumnValue<bool, bool> disponibilite(bool value) => _i1.ColumnValue(
    table.disponibilite,
    value,
  );

  _i1.ColumnValue<int, int> rechercheProduitId(int value) => _i1.ColumnValue(
    table.rechercheProduitId,
    value,
  );

  _i1.ColumnValue<int, int> pharmacieId(int? value) => _i1.ColumnValue(
    table.pharmacieId,
    value,
  );
}

class StockTable extends _i1.Table<int?> {
  StockTable({super.tableRelation}) : super(tableName: 'stock') {
    updateTable = StockUpdateTable(this);
    nomProduit = _i1.ColumnString(
      'nomProduit',
      this,
    );
    quantite = _i1.ColumnInt(
      'quantite',
      this,
    );
    prix = _i1.ColumnDouble(
      'prix',
      this,
    );
    disponibilite = _i1.ColumnBool(
      'disponibilite',
      this,
    );
    rechercheProduitId = _i1.ColumnInt(
      'rechercheProduitId',
      this,
    );
    pharmacieId = _i1.ColumnInt(
      'pharmacieId',
      this,
    );
  }

  late final StockUpdateTable updateTable;

  late final _i1.ColumnString nomProduit;

  late final _i1.ColumnInt quantite;

  late final _i1.ColumnDouble prix;

  late final _i1.ColumnBool disponibilite;

  late final _i1.ColumnInt rechercheProduitId;

  _i2.RechercherProduitTable? _rechercheProduit;

  late final _i1.ColumnInt pharmacieId;

  _i3.PharmacieTable? _pharmacie;

  _i2.RechercherProduitTable get rechercheProduit {
    if (_rechercheProduit != null) return _rechercheProduit!;
    _rechercheProduit = _i1.createRelationTable(
      relationFieldName: 'rechercheProduit',
      field: Stock.t.rechercheProduitId,
      foreignField: _i2.RechercherProduit.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.RechercherProduitTable(tableRelation: foreignTableRelation),
    );
    return _rechercheProduit!;
  }

  _i3.PharmacieTable get pharmacie {
    if (_pharmacie != null) return _pharmacie!;
    _pharmacie = _i1.createRelationTable(
      relationFieldName: 'pharmacie',
      field: Stock.t.pharmacieId,
      foreignField: _i3.Pharmacie.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.PharmacieTable(tableRelation: foreignTableRelation),
    );
    return _pharmacie!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    nomProduit,
    quantite,
    prix,
    disponibilite,
    rechercheProduitId,
    pharmacieId,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'rechercheProduit') {
      return rechercheProduit;
    }
    if (relationField == 'pharmacie') {
      return pharmacie;
    }
    return null;
  }
}

class StockInclude extends _i1.IncludeObject {
  StockInclude._({
    _i2.RechercherProduitInclude? rechercheProduit,
    _i3.PharmacieInclude? pharmacie,
  }) {
    _rechercheProduit = rechercheProduit;
    _pharmacie = pharmacie;
  }

  _i2.RechercherProduitInclude? _rechercheProduit;

  _i3.PharmacieInclude? _pharmacie;

  @override
  Map<String, _i1.Include?> get includes => {
    'rechercheProduit': _rechercheProduit,
    'pharmacie': _pharmacie,
  };

  @override
  _i1.Table<int?> get table => Stock.t;
}

class StockIncludeList extends _i1.IncludeList {
  StockIncludeList._({
    _i1.WhereExpressionBuilder<StockTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Stock.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Stock.t;
}

class StockRepository {
  const StockRepository._();

  final attachRow = const StockAttachRowRepository._();

  final detachRow = const StockDetachRowRepository._();

  /// Returns a list of [Stock]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Stock>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StockTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StockTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StockTable>? orderByList,
    _i1.Transaction? transaction,
    StockInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Stock>(
      where: where?.call(Stock.t),
      orderBy: orderBy?.call(Stock.t),
      orderByList: orderByList?.call(Stock.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Stock] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Stock?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StockTable>? where,
    int? offset,
    _i1.OrderByBuilder<StockTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StockTable>? orderByList,
    _i1.Transaction? transaction,
    StockInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Stock>(
      where: where?.call(Stock.t),
      orderBy: orderBy?.call(Stock.t),
      orderByList: orderByList?.call(Stock.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Stock] by its [id] or null if no such row exists.
  Future<Stock?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    StockInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Stock>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Stock]s in the list and returns the inserted rows.
  ///
  /// The returned [Stock]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Stock>> insert(
    _i1.DatabaseSession session,
    List<Stock> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Stock>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Stock] and returns the inserted row.
  ///
  /// The returned [Stock] will have its `id` field set.
  Future<Stock> insertRow(
    _i1.DatabaseSession session,
    Stock row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Stock>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Stock]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Stock>> update(
    _i1.DatabaseSession session,
    List<Stock> rows, {
    _i1.ColumnSelections<StockTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Stock>(
      rows,
      columns: columns?.call(Stock.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Stock]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Stock> updateRow(
    _i1.DatabaseSession session,
    Stock row, {
    _i1.ColumnSelections<StockTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Stock>(
      row,
      columns: columns?.call(Stock.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Stock] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Stock?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<StockUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Stock>(
      id,
      columnValues: columnValues(Stock.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Stock]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Stock>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<StockUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<StockTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StockTable>? orderBy,
    _i1.OrderByListBuilder<StockTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Stock>(
      columnValues: columnValues(Stock.t.updateTable),
      where: where(Stock.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Stock.t),
      orderByList: orderByList?.call(Stock.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Stock]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Stock>> delete(
    _i1.DatabaseSession session,
    List<Stock> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Stock>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Stock].
  Future<Stock> deleteRow(
    _i1.DatabaseSession session,
    Stock row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Stock>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Stock>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StockTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Stock>(
      where: where(Stock.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StockTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Stock>(
      where: where?.call(Stock.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Stock] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StockTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Stock>(
      where: where(Stock.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class StockAttachRowRepository {
  const StockAttachRowRepository._();

  /// Creates a relation between the given [Stock] and [RechercherProduit]
  /// by setting the [Stock]'s foreign key `rechercheProduitId` to refer to the [RechercherProduit].
  Future<void> rechercheProduit(
    _i1.DatabaseSession session,
    Stock stock,
    _i2.RechercherProduit rechercheProduit, {
    _i1.Transaction? transaction,
  }) async {
    if (stock.id == null) {
      throw ArgumentError.notNull('stock.id');
    }
    if (rechercheProduit.id == null) {
      throw ArgumentError.notNull('rechercheProduit.id');
    }

    var $stock = stock.copyWith(rechercheProduitId: rechercheProduit.id);
    await session.db.updateRow<Stock>(
      $stock,
      columns: [Stock.t.rechercheProduitId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Stock] and [Pharmacie]
  /// by setting the [Stock]'s foreign key `pharmacieId` to refer to the [Pharmacie].
  Future<void> pharmacie(
    _i1.DatabaseSession session,
    Stock stock,
    _i3.Pharmacie pharmacie, {
    _i1.Transaction? transaction,
  }) async {
    if (stock.id == null) {
      throw ArgumentError.notNull('stock.id');
    }
    if (pharmacie.id == null) {
      throw ArgumentError.notNull('pharmacie.id');
    }

    var $stock = stock.copyWith(pharmacieId: pharmacie.id);
    await session.db.updateRow<Stock>(
      $stock,
      columns: [Stock.t.pharmacieId],
      transaction: transaction,
    );
  }
}

class StockDetachRowRepository {
  const StockDetachRowRepository._();

  /// Detaches the relation between this [Stock] and the [Pharmacie] set in `pharmacie`
  /// by setting the [Stock]'s foreign key `pharmacieId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> pharmacie(
    _i1.DatabaseSession session,
    Stock stock, {
    _i1.Transaction? transaction,
  }) async {
    if (stock.id == null) {
      throw ArgumentError.notNull('stock.id');
    }

    var $stock = stock.copyWith(pharmacieId: null);
    await session.db.updateRow<Stock>(
      $stock,
      columns: [Stock.t.pharmacieId],
      transaction: transaction,
    );
  }
}
