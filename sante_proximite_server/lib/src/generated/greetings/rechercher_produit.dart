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
import '../greetings/profil_patient.dart' as _i2;
import 'package:sante_proximite_server/src/generated/protocol.dart' as _i3;

abstract class RechercherProduit
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RechercherProduit._({
    this.id,
    required this.termeRecherche,
    required this.dateHeure,
    required this.rayonKm,
    required this.profilPatientId,
    this.profilPatient,
  });

  factory RechercherProduit({
    int? id,
    required String termeRecherche,
    required DateTime dateHeure,
    required double rayonKm,
    required int profilPatientId,
    _i2.ProfilPatient? profilPatient,
  }) = _RechercherProduitImpl;

  factory RechercherProduit.fromJson(Map<String, dynamic> jsonSerialization) {
    return RechercherProduit(
      id: jsonSerialization['id'] as int?,
      termeRecherche: jsonSerialization['termeRecherche'] as String,
      dateHeure: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateHeure'],
      ),
      rayonKm: (jsonSerialization['rayonKm'] as num).toDouble(),
      profilPatientId: jsonSerialization['profilPatientId'] as int,
      profilPatient: jsonSerialization['profilPatient'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.ProfilPatient>(
              jsonSerialization['profilPatient'],
            ),
    );
  }

  static final t = RechercherProduitTable();

  static const db = RechercherProduitRepository._();

  @override
  int? id;

  String termeRecherche;

  DateTime dateHeure;

  double rayonKm;

  int profilPatientId;

  _i2.ProfilPatient? profilPatient;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RechercherProduit]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RechercherProduit copyWith({
    int? id,
    String? termeRecherche,
    DateTime? dateHeure,
    double? rayonKm,
    int? profilPatientId,
    _i2.ProfilPatient? profilPatient,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RechercherProduit',
      if (id != null) 'id': id,
      'termeRecherche': termeRecherche,
      'dateHeure': dateHeure.toJson(),
      'rayonKm': rayonKm,
      'profilPatientId': profilPatientId,
      if (profilPatient != null) 'profilPatient': profilPatient?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RechercherProduit',
      if (id != null) 'id': id,
      'termeRecherche': termeRecherche,
      'dateHeure': dateHeure.toJson(),
      'rayonKm': rayonKm,
      'profilPatientId': profilPatientId,
      if (profilPatient != null)
        'profilPatient': profilPatient?.toJsonForProtocol(),
    };
  }

  static RechercherProduitInclude include({
    _i2.ProfilPatientInclude? profilPatient,
  }) {
    return RechercherProduitInclude._(profilPatient: profilPatient);
  }

  static RechercherProduitIncludeList includeList({
    _i1.WhereExpressionBuilder<RechercherProduitTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RechercherProduitTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RechercherProduitTable>? orderByList,
    RechercherProduitInclude? include,
  }) {
    return RechercherProduitIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RechercherProduit.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RechercherProduit.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RechercherProduitImpl extends RechercherProduit {
  _RechercherProduitImpl({
    int? id,
    required String termeRecherche,
    required DateTime dateHeure,
    required double rayonKm,
    required int profilPatientId,
    _i2.ProfilPatient? profilPatient,
  }) : super._(
         id: id,
         termeRecherche: termeRecherche,
         dateHeure: dateHeure,
         rayonKm: rayonKm,
         profilPatientId: profilPatientId,
         profilPatient: profilPatient,
       );

  /// Returns a shallow copy of this [RechercherProduit]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RechercherProduit copyWith({
    Object? id = _Undefined,
    String? termeRecherche,
    DateTime? dateHeure,
    double? rayonKm,
    int? profilPatientId,
    Object? profilPatient = _Undefined,
  }) {
    return RechercherProduit(
      id: id is int? ? id : this.id,
      termeRecherche: termeRecherche ?? this.termeRecherche,
      dateHeure: dateHeure ?? this.dateHeure,
      rayonKm: rayonKm ?? this.rayonKm,
      profilPatientId: profilPatientId ?? this.profilPatientId,
      profilPatient: profilPatient is _i2.ProfilPatient?
          ? profilPatient
          : this.profilPatient?.copyWith(),
    );
  }
}

class RechercherProduitUpdateTable
    extends _i1.UpdateTable<RechercherProduitTable> {
  RechercherProduitUpdateTable(super.table);

  _i1.ColumnValue<String, String> termeRecherche(String value) =>
      _i1.ColumnValue(
        table.termeRecherche,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> dateHeure(DateTime value) =>
      _i1.ColumnValue(
        table.dateHeure,
        value,
      );

  _i1.ColumnValue<double, double> rayonKm(double value) => _i1.ColumnValue(
    table.rayonKm,
    value,
  );

  _i1.ColumnValue<int, int> profilPatientId(int value) => _i1.ColumnValue(
    table.profilPatientId,
    value,
  );
}

class RechercherProduitTable extends _i1.Table<int?> {
  RechercherProduitTable({super.tableRelation})
    : super(tableName: 'recherche_de_produit') {
    updateTable = RechercherProduitUpdateTable(this);
    termeRecherche = _i1.ColumnString(
      'termeRecherche',
      this,
    );
    dateHeure = _i1.ColumnDateTime(
      'dateHeure',
      this,
    );
    rayonKm = _i1.ColumnDouble(
      'rayonKm',
      this,
    );
    profilPatientId = _i1.ColumnInt(
      'profilPatientId',
      this,
    );
  }

  late final RechercherProduitUpdateTable updateTable;

  late final _i1.ColumnString termeRecherche;

  late final _i1.ColumnDateTime dateHeure;

  late final _i1.ColumnDouble rayonKm;

  late final _i1.ColumnInt profilPatientId;

  _i2.ProfilPatientTable? _profilPatient;

  _i2.ProfilPatientTable get profilPatient {
    if (_profilPatient != null) return _profilPatient!;
    _profilPatient = _i1.createRelationTable(
      relationFieldName: 'profilPatient',
      field: RechercherProduit.t.profilPatientId,
      foreignField: _i2.ProfilPatient.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.ProfilPatientTable(tableRelation: foreignTableRelation),
    );
    return _profilPatient!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    termeRecherche,
    dateHeure,
    rayonKm,
    profilPatientId,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'profilPatient') {
      return profilPatient;
    }
    return null;
  }
}

class RechercherProduitInclude extends _i1.IncludeObject {
  RechercherProduitInclude._({_i2.ProfilPatientInclude? profilPatient}) {
    _profilPatient = profilPatient;
  }

  _i2.ProfilPatientInclude? _profilPatient;

  @override
  Map<String, _i1.Include?> get includes => {'profilPatient': _profilPatient};

  @override
  _i1.Table<int?> get table => RechercherProduit.t;
}

class RechercherProduitIncludeList extends _i1.IncludeList {
  RechercherProduitIncludeList._({
    _i1.WhereExpressionBuilder<RechercherProduitTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RechercherProduit.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RechercherProduit.t;
}

class RechercherProduitRepository {
  const RechercherProduitRepository._();

  final attachRow = const RechercherProduitAttachRowRepository._();

  /// Returns a list of [RechercherProduit]s matching the given query parameters.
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
  Future<List<RechercherProduit>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RechercherProduitTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RechercherProduitTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RechercherProduitTable>? orderByList,
    _i1.Transaction? transaction,
    RechercherProduitInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RechercherProduit>(
      where: where?.call(RechercherProduit.t),
      orderBy: orderBy?.call(RechercherProduit.t),
      orderByList: orderByList?.call(RechercherProduit.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [RechercherProduit] matching the given query parameters.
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
  Future<RechercherProduit?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RechercherProduitTable>? where,
    int? offset,
    _i1.OrderByBuilder<RechercherProduitTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RechercherProduitTable>? orderByList,
    _i1.Transaction? transaction,
    RechercherProduitInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RechercherProduit>(
      where: where?.call(RechercherProduit.t),
      orderBy: orderBy?.call(RechercherProduit.t),
      orderByList: orderByList?.call(RechercherProduit.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RechercherProduit] by its [id] or null if no such row exists.
  Future<RechercherProduit?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    RechercherProduitInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RechercherProduit>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RechercherProduit]s in the list and returns the inserted rows.
  ///
  /// The returned [RechercherProduit]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<RechercherProduit>> insert(
    _i1.DatabaseSession session,
    List<RechercherProduit> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<RechercherProduit>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [RechercherProduit] and returns the inserted row.
  ///
  /// The returned [RechercherProduit] will have its `id` field set.
  Future<RechercherProduit> insertRow(
    _i1.DatabaseSession session,
    RechercherProduit row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RechercherProduit>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RechercherProduit]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RechercherProduit>> update(
    _i1.DatabaseSession session,
    List<RechercherProduit> rows, {
    _i1.ColumnSelections<RechercherProduitTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RechercherProduit>(
      rows,
      columns: columns?.call(RechercherProduit.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RechercherProduit]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RechercherProduit> updateRow(
    _i1.DatabaseSession session,
    RechercherProduit row, {
    _i1.ColumnSelections<RechercherProduitTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RechercherProduit>(
      row,
      columns: columns?.call(RechercherProduit.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RechercherProduit] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RechercherProduit?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<RechercherProduitUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RechercherProduit>(
      id,
      columnValues: columnValues(RechercherProduit.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RechercherProduit]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RechercherProduit>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<RechercherProduitUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<RechercherProduitTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RechercherProduitTable>? orderBy,
    _i1.OrderByListBuilder<RechercherProduitTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RechercherProduit>(
      columnValues: columnValues(RechercherProduit.t.updateTable),
      where: where(RechercherProduit.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RechercherProduit.t),
      orderByList: orderByList?.call(RechercherProduit.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RechercherProduit]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RechercherProduit>> delete(
    _i1.DatabaseSession session,
    List<RechercherProduit> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RechercherProduit>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RechercherProduit].
  Future<RechercherProduit> deleteRow(
    _i1.DatabaseSession session,
    RechercherProduit row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RechercherProduit>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RechercherProduit>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RechercherProduitTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RechercherProduit>(
      where: where(RechercherProduit.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RechercherProduitTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RechercherProduit>(
      where: where?.call(RechercherProduit.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RechercherProduit] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RechercherProduitTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RechercherProduit>(
      where: where(RechercherProduit.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RechercherProduitAttachRowRepository {
  const RechercherProduitAttachRowRepository._();

  /// Creates a relation between the given [RechercherProduit] and [ProfilPatient]
  /// by setting the [RechercherProduit]'s foreign key `profilPatientId` to refer to the [ProfilPatient].
  Future<void> profilPatient(
    _i1.DatabaseSession session,
    RechercherProduit rechercherProduit,
    _i2.ProfilPatient profilPatient, {
    _i1.Transaction? transaction,
  }) async {
    if (rechercherProduit.id == null) {
      throw ArgumentError.notNull('rechercherProduit.id');
    }
    if (profilPatient.id == null) {
      throw ArgumentError.notNull('profilPatient.id');
    }

    var $rechercherProduit = rechercherProduit.copyWith(
      profilPatientId: profilPatient.id,
    );
    await session.db.updateRow<RechercherProduit>(
      $rechercherProduit,
      columns: [RechercherProduit.t.profilPatientId],
      transaction: transaction,
    );
  }
}
