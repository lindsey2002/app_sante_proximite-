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
import '../greetings/pharmacie.dart' as _i3;
import 'package:sante_proximite_server/src/generated/protocol.dart' as _i4;

abstract class Ordonnance
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Ordonnance._({
    this.id,
    required this.dateEmission,
    this.dateExpiration,
    this.description,
    required this.statut,
    required this.photoOrdonnance,
    required this.profilPatientId,
    this.profilPatient,
    this.pharmacieId,
    this.pharmacie,
  });

  factory Ordonnance({
    int? id,
    required DateTime dateEmission,
    DateTime? dateExpiration,
    String? description,
    required String statut,
    required String photoOrdonnance,
    required int profilPatientId,
    _i2.ProfilPatient? profilPatient,
    int? pharmacieId,
    _i3.Pharmacie? pharmacie,
  }) = _OrdonnanceImpl;

  factory Ordonnance.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ordonnance(
      id: jsonSerialization['id'] as int?,
      dateEmission: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateEmission'],
      ),
      dateExpiration: jsonSerialization['dateExpiration'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['dateExpiration'],
            ),
      description: jsonSerialization['description'] as String?,
      statut: jsonSerialization['statut'] as String,
      photoOrdonnance: jsonSerialization['photoOrdonnance'] as String,
      profilPatientId: jsonSerialization['profilPatientId'] as int,
      profilPatient: jsonSerialization['profilPatient'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.ProfilPatient>(
              jsonSerialization['profilPatient'],
            ),
      pharmacieId: jsonSerialization['pharmacieId'] as int?,
      pharmacie: jsonSerialization['pharmacie'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.Pharmacie>(
              jsonSerialization['pharmacie'],
            ),
    );
  }

  static final t = OrdonnanceTable();

  static const db = OrdonnanceRepository._();

  @override
  int? id;

  DateTime dateEmission;

  DateTime? dateExpiration;

  String? description;

  String statut;

  String photoOrdonnance;

  int profilPatientId;

  _i2.ProfilPatient? profilPatient;

  int? pharmacieId;

  _i3.Pharmacie? pharmacie;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Ordonnance]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Ordonnance copyWith({
    int? id,
    DateTime? dateEmission,
    DateTime? dateExpiration,
    String? description,
    String? statut,
    String? photoOrdonnance,
    int? profilPatientId,
    _i2.ProfilPatient? profilPatient,
    int? pharmacieId,
    _i3.Pharmacie? pharmacie,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ordonnance',
      if (id != null) 'id': id,
      'dateEmission': dateEmission.toJson(),
      if (dateExpiration != null) 'dateExpiration': dateExpiration?.toJson(),
      if (description != null) 'description': description,
      'statut': statut,
      'photoOrdonnance': photoOrdonnance,
      'profilPatientId': profilPatientId,
      if (profilPatient != null) 'profilPatient': profilPatient?.toJson(),
      if (pharmacieId != null) 'pharmacieId': pharmacieId,
      if (pharmacie != null) 'pharmacie': pharmacie?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ordonnance',
      if (id != null) 'id': id,
      'dateEmission': dateEmission.toJson(),
      if (dateExpiration != null) 'dateExpiration': dateExpiration?.toJson(),
      if (description != null) 'description': description,
      'statut': statut,
      'photoOrdonnance': photoOrdonnance,
      'profilPatientId': profilPatientId,
      if (profilPatient != null)
        'profilPatient': profilPatient?.toJsonForProtocol(),
      if (pharmacieId != null) 'pharmacieId': pharmacieId,
      if (pharmacie != null) 'pharmacie': pharmacie?.toJsonForProtocol(),
    };
  }

  static OrdonnanceInclude include({
    _i2.ProfilPatientInclude? profilPatient,
    _i3.PharmacieInclude? pharmacie,
  }) {
    return OrdonnanceInclude._(
      profilPatient: profilPatient,
      pharmacie: pharmacie,
    );
  }

  static OrdonnanceIncludeList includeList({
    _i1.WhereExpressionBuilder<OrdonnanceTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OrdonnanceTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OrdonnanceTable>? orderByList,
    OrdonnanceInclude? include,
  }) {
    return OrdonnanceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ordonnance.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Ordonnance.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrdonnanceImpl extends Ordonnance {
  _OrdonnanceImpl({
    int? id,
    required DateTime dateEmission,
    DateTime? dateExpiration,
    String? description,
    required String statut,
    required String photoOrdonnance,
    required int profilPatientId,
    _i2.ProfilPatient? profilPatient,
    int? pharmacieId,
    _i3.Pharmacie? pharmacie,
  }) : super._(
         id: id,
         dateEmission: dateEmission,
         dateExpiration: dateExpiration,
         description: description,
         statut: statut,
         photoOrdonnance: photoOrdonnance,
         profilPatientId: profilPatientId,
         profilPatient: profilPatient,
         pharmacieId: pharmacieId,
         pharmacie: pharmacie,
       );

  /// Returns a shallow copy of this [Ordonnance]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Ordonnance copyWith({
    Object? id = _Undefined,
    DateTime? dateEmission,
    Object? dateExpiration = _Undefined,
    Object? description = _Undefined,
    String? statut,
    String? photoOrdonnance,
    int? profilPatientId,
    Object? profilPatient = _Undefined,
    Object? pharmacieId = _Undefined,
    Object? pharmacie = _Undefined,
  }) {
    return Ordonnance(
      id: id is int? ? id : this.id,
      dateEmission: dateEmission ?? this.dateEmission,
      dateExpiration: dateExpiration is DateTime?
          ? dateExpiration
          : this.dateExpiration,
      description: description is String? ? description : this.description,
      statut: statut ?? this.statut,
      photoOrdonnance: photoOrdonnance ?? this.photoOrdonnance,
      profilPatientId: profilPatientId ?? this.profilPatientId,
      profilPatient: profilPatient is _i2.ProfilPatient?
          ? profilPatient
          : this.profilPatient?.copyWith(),
      pharmacieId: pharmacieId is int? ? pharmacieId : this.pharmacieId,
      pharmacie: pharmacie is _i3.Pharmacie?
          ? pharmacie
          : this.pharmacie?.copyWith(),
    );
  }
}

class OrdonnanceUpdateTable extends _i1.UpdateTable<OrdonnanceTable> {
  OrdonnanceUpdateTable(super.table);

  _i1.ColumnValue<DateTime, DateTime> dateEmission(DateTime value) =>
      _i1.ColumnValue(
        table.dateEmission,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> dateExpiration(DateTime? value) =>
      _i1.ColumnValue(
        table.dateExpiration,
        value,
      );

  _i1.ColumnValue<String, String> description(String? value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<String, String> statut(String value) => _i1.ColumnValue(
    table.statut,
    value,
  );

  _i1.ColumnValue<String, String> photoOrdonnance(String value) =>
      _i1.ColumnValue(
        table.photoOrdonnance,
        value,
      );

  _i1.ColumnValue<int, int> profilPatientId(int value) => _i1.ColumnValue(
    table.profilPatientId,
    value,
  );

  _i1.ColumnValue<int, int> pharmacieId(int? value) => _i1.ColumnValue(
    table.pharmacieId,
    value,
  );
}

class OrdonnanceTable extends _i1.Table<int?> {
  OrdonnanceTable({super.tableRelation}) : super(tableName: 'ordonnance') {
    updateTable = OrdonnanceUpdateTable(this);
    dateEmission = _i1.ColumnDateTime(
      'dateEmission',
      this,
    );
    dateExpiration = _i1.ColumnDateTime(
      'dateExpiration',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    statut = _i1.ColumnString(
      'statut',
      this,
    );
    photoOrdonnance = _i1.ColumnString(
      'photoOrdonnance',
      this,
    );
    profilPatientId = _i1.ColumnInt(
      'profilPatientId',
      this,
    );
    pharmacieId = _i1.ColumnInt(
      'pharmacieId',
      this,
    );
  }

  late final OrdonnanceUpdateTable updateTable;

  late final _i1.ColumnDateTime dateEmission;

  late final _i1.ColumnDateTime dateExpiration;

  late final _i1.ColumnString description;

  late final _i1.ColumnString statut;

  late final _i1.ColumnString photoOrdonnance;

  late final _i1.ColumnInt profilPatientId;

  _i2.ProfilPatientTable? _profilPatient;

  late final _i1.ColumnInt pharmacieId;

  _i3.PharmacieTable? _pharmacie;

  _i2.ProfilPatientTable get profilPatient {
    if (_profilPatient != null) return _profilPatient!;
    _profilPatient = _i1.createRelationTable(
      relationFieldName: 'profilPatient',
      field: Ordonnance.t.profilPatientId,
      foreignField: _i2.ProfilPatient.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.ProfilPatientTable(tableRelation: foreignTableRelation),
    );
    return _profilPatient!;
  }

  _i3.PharmacieTable get pharmacie {
    if (_pharmacie != null) return _pharmacie!;
    _pharmacie = _i1.createRelationTable(
      relationFieldName: 'pharmacie',
      field: Ordonnance.t.pharmacieId,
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
    dateEmission,
    dateExpiration,
    description,
    statut,
    photoOrdonnance,
    profilPatientId,
    pharmacieId,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'profilPatient') {
      return profilPatient;
    }
    if (relationField == 'pharmacie') {
      return pharmacie;
    }
    return null;
  }
}

class OrdonnanceInclude extends _i1.IncludeObject {
  OrdonnanceInclude._({
    _i2.ProfilPatientInclude? profilPatient,
    _i3.PharmacieInclude? pharmacie,
  }) {
    _profilPatient = profilPatient;
    _pharmacie = pharmacie;
  }

  _i2.ProfilPatientInclude? _profilPatient;

  _i3.PharmacieInclude? _pharmacie;

  @override
  Map<String, _i1.Include?> get includes => {
    'profilPatient': _profilPatient,
    'pharmacie': _pharmacie,
  };

  @override
  _i1.Table<int?> get table => Ordonnance.t;
}

class OrdonnanceIncludeList extends _i1.IncludeList {
  OrdonnanceIncludeList._({
    _i1.WhereExpressionBuilder<OrdonnanceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Ordonnance.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Ordonnance.t;
}

class OrdonnanceRepository {
  const OrdonnanceRepository._();

  final attachRow = const OrdonnanceAttachRowRepository._();

  final detachRow = const OrdonnanceDetachRowRepository._();

  /// Returns a list of [Ordonnance]s matching the given query parameters.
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
  Future<List<Ordonnance>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OrdonnanceTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OrdonnanceTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OrdonnanceTable>? orderByList,
    _i1.Transaction? transaction,
    OrdonnanceInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Ordonnance>(
      where: where?.call(Ordonnance.t),
      orderBy: orderBy?.call(Ordonnance.t),
      orderByList: orderByList?.call(Ordonnance.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Ordonnance] matching the given query parameters.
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
  Future<Ordonnance?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OrdonnanceTable>? where,
    int? offset,
    _i1.OrderByBuilder<OrdonnanceTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OrdonnanceTable>? orderByList,
    _i1.Transaction? transaction,
    OrdonnanceInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Ordonnance>(
      where: where?.call(Ordonnance.t),
      orderBy: orderBy?.call(Ordonnance.t),
      orderByList: orderByList?.call(Ordonnance.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Ordonnance] by its [id] or null if no such row exists.
  Future<Ordonnance?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    OrdonnanceInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Ordonnance>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Ordonnance]s in the list and returns the inserted rows.
  ///
  /// The returned [Ordonnance]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Ordonnance>> insert(
    _i1.DatabaseSession session,
    List<Ordonnance> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Ordonnance>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Ordonnance] and returns the inserted row.
  ///
  /// The returned [Ordonnance] will have its `id` field set.
  Future<Ordonnance> insertRow(
    _i1.DatabaseSession session,
    Ordonnance row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Ordonnance>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Ordonnance]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Ordonnance>> update(
    _i1.DatabaseSession session,
    List<Ordonnance> rows, {
    _i1.ColumnSelections<OrdonnanceTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Ordonnance>(
      rows,
      columns: columns?.call(Ordonnance.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ordonnance]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Ordonnance> updateRow(
    _i1.DatabaseSession session,
    Ordonnance row, {
    _i1.ColumnSelections<OrdonnanceTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Ordonnance>(
      row,
      columns: columns?.call(Ordonnance.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ordonnance] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Ordonnance?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<OrdonnanceUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Ordonnance>(
      id,
      columnValues: columnValues(Ordonnance.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Ordonnance]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Ordonnance>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<OrdonnanceUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<OrdonnanceTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OrdonnanceTable>? orderBy,
    _i1.OrderByListBuilder<OrdonnanceTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Ordonnance>(
      columnValues: columnValues(Ordonnance.t.updateTable),
      where: where(Ordonnance.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ordonnance.t),
      orderByList: orderByList?.call(Ordonnance.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Ordonnance]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Ordonnance>> delete(
    _i1.DatabaseSession session,
    List<Ordonnance> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Ordonnance>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Ordonnance].
  Future<Ordonnance> deleteRow(
    _i1.DatabaseSession session,
    Ordonnance row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Ordonnance>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Ordonnance>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<OrdonnanceTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Ordonnance>(
      where: where(Ordonnance.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OrdonnanceTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Ordonnance>(
      where: where?.call(Ordonnance.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Ordonnance] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<OrdonnanceTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Ordonnance>(
      where: where(Ordonnance.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class OrdonnanceAttachRowRepository {
  const OrdonnanceAttachRowRepository._();

  /// Creates a relation between the given [Ordonnance] and [ProfilPatient]
  /// by setting the [Ordonnance]'s foreign key `profilPatientId` to refer to the [ProfilPatient].
  Future<void> profilPatient(
    _i1.DatabaseSession session,
    Ordonnance ordonnance,
    _i2.ProfilPatient profilPatient, {
    _i1.Transaction? transaction,
  }) async {
    if (ordonnance.id == null) {
      throw ArgumentError.notNull('ordonnance.id');
    }
    if (profilPatient.id == null) {
      throw ArgumentError.notNull('profilPatient.id');
    }

    var $ordonnance = ordonnance.copyWith(profilPatientId: profilPatient.id);
    await session.db.updateRow<Ordonnance>(
      $ordonnance,
      columns: [Ordonnance.t.profilPatientId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Ordonnance] and [Pharmacie]
  /// by setting the [Ordonnance]'s foreign key `pharmacieId` to refer to the [Pharmacie].
  Future<void> pharmacie(
    _i1.DatabaseSession session,
    Ordonnance ordonnance,
    _i3.Pharmacie pharmacie, {
    _i1.Transaction? transaction,
  }) async {
    if (ordonnance.id == null) {
      throw ArgumentError.notNull('ordonnance.id');
    }
    if (pharmacie.id == null) {
      throw ArgumentError.notNull('pharmacie.id');
    }

    var $ordonnance = ordonnance.copyWith(pharmacieId: pharmacie.id);
    await session.db.updateRow<Ordonnance>(
      $ordonnance,
      columns: [Ordonnance.t.pharmacieId],
      transaction: transaction,
    );
  }
}

class OrdonnanceDetachRowRepository {
  const OrdonnanceDetachRowRepository._();

  /// Detaches the relation between this [Ordonnance] and the [Pharmacie] set in `pharmacie`
  /// by setting the [Ordonnance]'s foreign key `pharmacieId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> pharmacie(
    _i1.DatabaseSession session,
    Ordonnance ordonnance, {
    _i1.Transaction? transaction,
  }) async {
    if (ordonnance.id == null) {
      throw ArgumentError.notNull('ordonnance.id');
    }

    var $ordonnance = ordonnance.copyWith(pharmacieId: null);
    await session.db.updateRow<Ordonnance>(
      $ordonnance,
      columns: [Ordonnance.t.pharmacieId],
      transaction: transaction,
    );
  }
}
