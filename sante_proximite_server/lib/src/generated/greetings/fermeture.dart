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

import '../protocol.dart' as _i1;
import 'package:serverpod/serverpod.dart' as _i2;
import '../greetings/hopital.dart' as _i3;
import '../greetings/pharmacie.dart' as _i4;
import 'package:sante_proximite_server/src/generated/protocol.dart' as _i5;

abstract class Fermeture extends _i1.Evenement
    implements _i2.TableRow<int?>, _i2.ProtocolSerialization {
  Fermeture._({
    this.id,
    required super.titre,
    required super.description,
    required super.dateDebut,
    required super.dateFin,
    required super.typeEvenement,
    required this.motif,
    this.hopitalId,
    this.hopital,
    this.pharmacieId,
    this.pharmacie,
  });

  factory Fermeture({
    int? id,
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String typeEvenement,
    required String motif,
    int? hopitalId,
    _i3.Hopital? hopital,
    int? pharmacieId,
    _i4.Pharmacie? pharmacie,
  }) = _FermetureImpl;

  factory Fermeture.fromJson(Map<String, dynamic> jsonSerialization) {
    return Fermeture(
      id: jsonSerialization['id'] as int?,
      titre: jsonSerialization['titre'] as String,
      description: jsonSerialization['description'] as String,
      dateDebut: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateDebut'],
      ),
      dateFin: _i2.DateTimeJsonExtension.fromJson(jsonSerialization['dateFin']),
      typeEvenement: jsonSerialization['typeEvenement'] as String,
      motif: jsonSerialization['motif'] as String,
      hopitalId: jsonSerialization['hopitalId'] as int?,
      hopital: jsonSerialization['hopital'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.Hopital>(
              jsonSerialization['hopital'],
            ),
      pharmacieId: jsonSerialization['pharmacieId'] as int?,
      pharmacie: jsonSerialization['pharmacie'] == null
          ? null
          : _i5.Protocol().deserialize<_i4.Pharmacie>(
              jsonSerialization['pharmacie'],
            ),
    );
  }

  static final t = FermetureTable();

  static const db = FermetureRepository._();

  @override
  int? id;

  String motif;

  int? hopitalId;

  _i3.Hopital? hopital;

  int? pharmacieId;

  _i4.Pharmacie? pharmacie;

  @override
  _i2.Table<int?> get table => t;

  /// Returns a shallow copy of this [Fermeture]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  Fermeture copyWith({
    int? id,
    String? titre,
    String? description,
    DateTime? dateDebut,
    DateTime? dateFin,
    String? typeEvenement,
    String? motif,
    int? hopitalId,
    _i3.Hopital? hopital,
    int? pharmacieId,
    _i4.Pharmacie? pharmacie,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Fermeture',
      if (id != null) 'id': id,
      'titre': titre,
      'description': description,
      'dateDebut': dateDebut.toJson(),
      'dateFin': dateFin.toJson(),
      'typeEvenement': typeEvenement,
      'motif': motif,
      if (hopitalId != null) 'hopitalId': hopitalId,
      if (hopital != null) 'hopital': hopital?.toJson(),
      if (pharmacieId != null) 'pharmacieId': pharmacieId,
      if (pharmacie != null) 'pharmacie': pharmacie?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Fermeture',
      if (id != null) 'id': id,
      'titre': titre,
      'description': description,
      'dateDebut': dateDebut.toJson(),
      'dateFin': dateFin.toJson(),
      'typeEvenement': typeEvenement,
      'motif': motif,
      if (hopitalId != null) 'hopitalId': hopitalId,
      if (hopital != null) 'hopital': hopital?.toJsonForProtocol(),
      if (pharmacieId != null) 'pharmacieId': pharmacieId,
      if (pharmacie != null) 'pharmacie': pharmacie?.toJsonForProtocol(),
    };
  }

  static FermetureInclude include({
    _i3.HopitalInclude? hopital,
    _i4.PharmacieInclude? pharmacie,
  }) {
    return FermetureInclude._(
      hopital: hopital,
      pharmacie: pharmacie,
    );
  }

  static FermetureIncludeList includeList({
    _i2.WhereExpressionBuilder<FermetureTable>? where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<FermetureTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<FermetureTable>? orderByList,
    FermetureInclude? include,
  }) {
    return FermetureIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Fermeture.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Fermeture.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FermetureImpl extends Fermeture {
  _FermetureImpl({
    int? id,
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String typeEvenement,
    required String motif,
    int? hopitalId,
    _i3.Hopital? hopital,
    int? pharmacieId,
    _i4.Pharmacie? pharmacie,
  }) : super._(
         id: id,
         titre: titre,
         description: description,
         dateDebut: dateDebut,
         dateFin: dateFin,
         typeEvenement: typeEvenement,
         motif: motif,
         hopitalId: hopitalId,
         hopital: hopital,
         pharmacieId: pharmacieId,
         pharmacie: pharmacie,
       );

  /// Returns a shallow copy of this [Fermeture]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  Fermeture copyWith({
    Object? id = _Undefined,
    String? titre,
    String? description,
    DateTime? dateDebut,
    DateTime? dateFin,
    String? typeEvenement,
    String? motif,
    Object? hopitalId = _Undefined,
    Object? hopital = _Undefined,
    Object? pharmacieId = _Undefined,
    Object? pharmacie = _Undefined,
  }) {
    return Fermeture(
      id: id is int? ? id : this.id,
      titre: titre ?? this.titre,
      description: description ?? this.description,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      typeEvenement: typeEvenement ?? this.typeEvenement,
      motif: motif ?? this.motif,
      hopitalId: hopitalId is int? ? hopitalId : this.hopitalId,
      hopital: hopital is _i3.Hopital? ? hopital : this.hopital?.copyWith(),
      pharmacieId: pharmacieId is int? ? pharmacieId : this.pharmacieId,
      pharmacie: pharmacie is _i4.Pharmacie?
          ? pharmacie
          : this.pharmacie?.copyWith(),
    );
  }
}

class FermetureUpdateTable extends _i2.UpdateTable<FermetureTable> {
  FermetureUpdateTable(super.table);

  _i2.ColumnValue<String, String> titre(String value) => _i2.ColumnValue(
    table.titre,
    value,
  );

  _i2.ColumnValue<String, String> description(String value) => _i2.ColumnValue(
    table.description,
    value,
  );

  _i2.ColumnValue<DateTime, DateTime> dateDebut(DateTime value) =>
      _i2.ColumnValue(
        table.dateDebut,
        value,
      );

  _i2.ColumnValue<DateTime, DateTime> dateFin(DateTime value) =>
      _i2.ColumnValue(
        table.dateFin,
        value,
      );

  _i2.ColumnValue<String, String> typeEvenement(String value) =>
      _i2.ColumnValue(
        table.typeEvenement,
        value,
      );

  _i2.ColumnValue<String, String> motif(String value) => _i2.ColumnValue(
    table.motif,
    value,
  );

  _i2.ColumnValue<int, int> hopitalId(int? value) => _i2.ColumnValue(
    table.hopitalId,
    value,
  );

  _i2.ColumnValue<int, int> pharmacieId(int? value) => _i2.ColumnValue(
    table.pharmacieId,
    value,
  );
}

class FermetureTable extends _i2.Table<int?> {
  FermetureTable({super.tableRelation}) : super(tableName: 'fermeture') {
    updateTable = FermetureUpdateTable(this);
    titre = _i2.ColumnString(
      'titre',
      this,
    );
    description = _i2.ColumnString(
      'description',
      this,
    );
    dateDebut = _i2.ColumnDateTime(
      'dateDebut',
      this,
    );
    dateFin = _i2.ColumnDateTime(
      'dateFin',
      this,
    );
    typeEvenement = _i2.ColumnString(
      'typeEvenement',
      this,
    );
    motif = _i2.ColumnString(
      'motif',
      this,
    );
    hopitalId = _i2.ColumnInt(
      'hopitalId',
      this,
    );
    pharmacieId = _i2.ColumnInt(
      'pharmacieId',
      this,
    );
  }

  late final FermetureUpdateTable updateTable;

  late final _i2.ColumnString titre;

  late final _i2.ColumnString description;

  late final _i2.ColumnDateTime dateDebut;

  late final _i2.ColumnDateTime dateFin;

  late final _i2.ColumnString typeEvenement;

  late final _i2.ColumnString motif;

  late final _i2.ColumnInt hopitalId;

  _i3.HopitalTable? _hopital;

  late final _i2.ColumnInt pharmacieId;

  _i4.PharmacieTable? _pharmacie;

  _i3.HopitalTable get hopital {
    if (_hopital != null) return _hopital!;
    _hopital = _i2.createRelationTable(
      relationFieldName: 'hopital',
      field: Fermeture.t.hopitalId,
      foreignField: _i3.Hopital.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.HopitalTable(tableRelation: foreignTableRelation),
    );
    return _hopital!;
  }

  _i4.PharmacieTable get pharmacie {
    if (_pharmacie != null) return _pharmacie!;
    _pharmacie = _i2.createRelationTable(
      relationFieldName: 'pharmacie',
      field: Fermeture.t.pharmacieId,
      foreignField: _i4.Pharmacie.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i4.PharmacieTable(tableRelation: foreignTableRelation),
    );
    return _pharmacie!;
  }

  @override
  List<_i2.Column> get columns => [
    id,
    titre,
    description,
    dateDebut,
    dateFin,
    typeEvenement,
    motif,
    hopitalId,
    pharmacieId,
  ];

  @override
  _i2.Table? getRelationTable(String relationField) {
    if (relationField == 'hopital') {
      return hopital;
    }
    if (relationField == 'pharmacie') {
      return pharmacie;
    }
    return null;
  }
}

class FermetureInclude extends _i2.IncludeObject {
  FermetureInclude._({
    _i3.HopitalInclude? hopital,
    _i4.PharmacieInclude? pharmacie,
  }) {
    _hopital = hopital;
    _pharmacie = pharmacie;
  }

  _i3.HopitalInclude? _hopital;

  _i4.PharmacieInclude? _pharmacie;

  @override
  Map<String, _i2.Include?> get includes => {
    'hopital': _hopital,
    'pharmacie': _pharmacie,
  };

  @override
  _i2.Table<int?> get table => Fermeture.t;
}

class FermetureIncludeList extends _i2.IncludeList {
  FermetureIncludeList._({
    _i2.WhereExpressionBuilder<FermetureTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Fermeture.t);
  }

  @override
  Map<String, _i2.Include?> get includes => include?.includes ?? {};

  @override
  _i2.Table<int?> get table => Fermeture.t;
}

class FermetureRepository {
  const FermetureRepository._();

  final attachRow = const FermetureAttachRowRepository._();

  final detachRow = const FermetureDetachRowRepository._();

  /// Returns a list of [Fermeture]s matching the given query parameters.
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
  Future<List<Fermeture>> find(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<FermetureTable>? where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<FermetureTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<FermetureTable>? orderByList,
    _i2.Transaction? transaction,
    FermetureInclude? include,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Fermeture>(
      where: where?.call(Fermeture.t),
      orderBy: orderBy?.call(Fermeture.t),
      orderByList: orderByList?.call(Fermeture.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Fermeture] matching the given query parameters.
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
  Future<Fermeture?> findFirstRow(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<FermetureTable>? where,
    int? offset,
    _i2.OrderByBuilder<FermetureTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<FermetureTable>? orderByList,
    _i2.Transaction? transaction,
    FermetureInclude? include,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Fermeture>(
      where: where?.call(Fermeture.t),
      orderBy: orderBy?.call(Fermeture.t),
      orderByList: orderByList?.call(Fermeture.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Fermeture] by its [id] or null if no such row exists.
  Future<Fermeture?> findById(
    _i2.DatabaseSession session,
    int id, {
    _i2.Transaction? transaction,
    FermetureInclude? include,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Fermeture>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Fermeture]s in the list and returns the inserted rows.
  ///
  /// The returned [Fermeture]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Fermeture>> insert(
    _i2.DatabaseSession session,
    List<Fermeture> rows, {
    _i2.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Fermeture>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Fermeture] and returns the inserted row.
  ///
  /// The returned [Fermeture] will have its `id` field set.
  Future<Fermeture> insertRow(
    _i2.DatabaseSession session,
    Fermeture row, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.insertRow<Fermeture>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Fermeture]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Fermeture>> update(
    _i2.DatabaseSession session,
    List<Fermeture> rows, {
    _i2.ColumnSelections<FermetureTable>? columns,
    _i2.Transaction? transaction,
  }) async {
    return session.db.update<Fermeture>(
      rows,
      columns: columns?.call(Fermeture.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Fermeture]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Fermeture> updateRow(
    _i2.DatabaseSession session,
    Fermeture row, {
    _i2.ColumnSelections<FermetureTable>? columns,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateRow<Fermeture>(
      row,
      columns: columns?.call(Fermeture.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Fermeture] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Fermeture?> updateById(
    _i2.DatabaseSession session,
    int id, {
    required _i2.ColumnValueListBuilder<FermetureUpdateTable> columnValues,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateById<Fermeture>(
      id,
      columnValues: columnValues(Fermeture.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Fermeture]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Fermeture>> updateWhere(
    _i2.DatabaseSession session, {
    required _i2.ColumnValueListBuilder<FermetureUpdateTable> columnValues,
    required _i2.WhereExpressionBuilder<FermetureTable> where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<FermetureTable>? orderBy,
    _i2.OrderByListBuilder<FermetureTable>? orderByList,
    bool orderDescending = false,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Fermeture>(
      columnValues: columnValues(Fermeture.t.updateTable),
      where: where(Fermeture.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Fermeture.t),
      orderByList: orderByList?.call(Fermeture.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Fermeture]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Fermeture>> delete(
    _i2.DatabaseSession session,
    List<Fermeture> rows, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.delete<Fermeture>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Fermeture].
  Future<Fermeture> deleteRow(
    _i2.DatabaseSession session,
    Fermeture row, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Fermeture>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Fermeture>> deleteWhere(
    _i2.DatabaseSession session, {
    required _i2.WhereExpressionBuilder<FermetureTable> where,
    _i2.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Fermeture>(
      where: where(Fermeture.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<FermetureTable>? where,
    int? limit,
    _i2.Transaction? transaction,
  }) async {
    return session.db.count<Fermeture>(
      where: where?.call(Fermeture.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Fermeture] rows matching the [where] expression.
  Future<void> lockRows(
    _i2.DatabaseSession session, {
    required _i2.WhereExpressionBuilder<FermetureTable> where,
    required _i2.LockMode lockMode,
    required _i2.Transaction transaction,
    _i2.LockBehavior lockBehavior = _i2.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Fermeture>(
      where: where(Fermeture.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class FermetureAttachRowRepository {
  const FermetureAttachRowRepository._();

  /// Creates a relation between the given [Fermeture] and [Hopital]
  /// by setting the [Fermeture]'s foreign key `hopitalId` to refer to the [Hopital].
  Future<void> hopital(
    _i2.DatabaseSession session,
    Fermeture fermeture,
    _i3.Hopital hopital, {
    _i2.Transaction? transaction,
  }) async {
    if (fermeture.id == null) {
      throw ArgumentError.notNull('fermeture.id');
    }
    if (hopital.id == null) {
      throw ArgumentError.notNull('hopital.id');
    }

    var $fermeture = fermeture.copyWith(hopitalId: hopital.id);
    await session.db.updateRow<Fermeture>(
      $fermeture,
      columns: [Fermeture.t.hopitalId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Fermeture] and [Pharmacie]
  /// by setting the [Fermeture]'s foreign key `pharmacieId` to refer to the [Pharmacie].
  Future<void> pharmacie(
    _i2.DatabaseSession session,
    Fermeture fermeture,
    _i4.Pharmacie pharmacie, {
    _i2.Transaction? transaction,
  }) async {
    if (fermeture.id == null) {
      throw ArgumentError.notNull('fermeture.id');
    }
    if (pharmacie.id == null) {
      throw ArgumentError.notNull('pharmacie.id');
    }

    var $fermeture = fermeture.copyWith(pharmacieId: pharmacie.id);
    await session.db.updateRow<Fermeture>(
      $fermeture,
      columns: [Fermeture.t.pharmacieId],
      transaction: transaction,
    );
  }
}

class FermetureDetachRowRepository {
  const FermetureDetachRowRepository._();

  /// Detaches the relation between this [Fermeture] and the [Hopital] set in `hopital`
  /// by setting the [Fermeture]'s foreign key `hopitalId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> hopital(
    _i2.DatabaseSession session,
    Fermeture fermeture, {
    _i2.Transaction? transaction,
  }) async {
    if (fermeture.id == null) {
      throw ArgumentError.notNull('fermeture.id');
    }

    var $fermeture = fermeture.copyWith(hopitalId: null);
    await session.db.updateRow<Fermeture>(
      $fermeture,
      columns: [Fermeture.t.hopitalId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [Fermeture] and the [Pharmacie] set in `pharmacie`
  /// by setting the [Fermeture]'s foreign key `pharmacieId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> pharmacie(
    _i2.DatabaseSession session,
    Fermeture fermeture, {
    _i2.Transaction? transaction,
  }) async {
    if (fermeture.id == null) {
      throw ArgumentError.notNull('fermeture.id');
    }

    var $fermeture = fermeture.copyWith(pharmacieId: null);
    await session.db.updateRow<Fermeture>(
      $fermeture,
      columns: [Fermeture.t.pharmacieId],
      transaction: transaction,
    );
  }
}
