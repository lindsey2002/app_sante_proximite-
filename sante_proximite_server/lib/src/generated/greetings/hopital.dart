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

import '../protocol.dart' as _i1;
import 'package:serverpod/serverpod.dart' as _i2;

abstract class Hopital extends _i1.StructureDeSante
    implements _i2.TableRow<int?>, _i2.ProtocolSerialization {
  Hopital._({
    this.id,
    required super.nomEtablissement,
    required super.adresse,
    required super.latitude,
    required super.longitude,
    super.telephone,
    required super.email,
    super.estActif,
    super.statutValidation,
    required this.urgences24h,
    required this.capaciteLits,
    required this.specialites,
    required this.description,
    required this.typeHopital,
  });

  factory Hopital({
    int? id,
    required String nomEtablissement,
    required String adresse,
    required double latitude,
    required double longitude,
    String? telephone,
    required String email,
    bool? estActif,
    String? statutValidation,
    required bool urgences24h,
    required int capaciteLits,
    required String specialites,
    required String description,
    required String typeHopital,
  }) = _HopitalImpl;

  factory Hopital.fromJson(Map<String, dynamic> jsonSerialization) {
    return Hopital(
      id: jsonSerialization['id'] as int?,
      nomEtablissement: jsonSerialization['nomEtablissement'] as String,
      adresse: jsonSerialization['adresse'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      telephone: jsonSerialization['telephone'] as String?,
      email: jsonSerialization['email'] as String,
      estActif: jsonSerialization['estActif'] == null
          ? null
          : _i2.BoolJsonExtension.fromJson(jsonSerialization['estActif']),
      statutValidation: jsonSerialization['statutValidation'] as String?,
      urgences24h: _i2.BoolJsonExtension.fromJson(
        jsonSerialization['urgences24h'],
      ),
      capaciteLits: jsonSerialization['capaciteLits'] as int,
      specialites: jsonSerialization['specialites'] as String,
      description: jsonSerialization['description'] as String,
      typeHopital: jsonSerialization['typeHopital'] as String,
    );
  }

  static final t = HopitalTable();

  static const db = HopitalRepository._();

  @override
  int? id;

  bool urgences24h;

  int capaciteLits;

  String specialites;

  String description;

  String typeHopital;

  @override
  _i2.Table<int?> get table => t;

  /// Returns a shallow copy of this [Hopital]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  Hopital copyWith({
    int? id,
    String? nomEtablissement,
    String? adresse,
    double? latitude,
    double? longitude,
    Object? telephone,
    String? email,
    bool? estActif,
    String? statutValidation,
    bool? urgences24h,
    int? capaciteLits,
    String? specialites,
    String? description,
    String? typeHopital,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Hopital',
      if (id != null) 'id': id,
      'nomEtablissement': nomEtablissement,
      'adresse': adresse,
      'latitude': latitude,
      'longitude': longitude,
      if (telephone != null) 'telephone': telephone,
      'email': email,
      'estActif': estActif,
      'statutValidation': statutValidation,
      'urgences24h': urgences24h,
      'capaciteLits': capaciteLits,
      'specialites': specialites,
      'description': description,
      'typeHopital': typeHopital,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Hopital',
      if (id != null) 'id': id,
      'nomEtablissement': nomEtablissement,
      'adresse': adresse,
      'latitude': latitude,
      'longitude': longitude,
      if (telephone != null) 'telephone': telephone,
      'email': email,
      'estActif': estActif,
      'statutValidation': statutValidation,
      'urgences24h': urgences24h,
      'capaciteLits': capaciteLits,
      'specialites': specialites,
      'description': description,
      'typeHopital': typeHopital,
    };
  }

  static HopitalInclude include() {
    return HopitalInclude._();
  }

  static HopitalIncludeList includeList({
    _i2.WhereExpressionBuilder<HopitalTable>? where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<HopitalTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<HopitalTable>? orderByList,
    HopitalInclude? include,
  }) {
    return HopitalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Hopital.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Hopital.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HopitalImpl extends Hopital {
  _HopitalImpl({
    int? id,
    required String nomEtablissement,
    required String adresse,
    required double latitude,
    required double longitude,
    String? telephone,
    required String email,
    bool? estActif,
    String? statutValidation,
    required bool urgences24h,
    required int capaciteLits,
    required String specialites,
    required String description,
    required String typeHopital,
  }) : super._(
         id: id,
         nomEtablissement: nomEtablissement,
         adresse: adresse,
         latitude: latitude,
         longitude: longitude,
         telephone: telephone,
         email: email,
         estActif: estActif,
         statutValidation: statutValidation,
         urgences24h: urgences24h,
         capaciteLits: capaciteLits,
         specialites: specialites,
         description: description,
         typeHopital: typeHopital,
       );

  /// Returns a shallow copy of this [Hopital]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  Hopital copyWith({
    Object? id = _Undefined,
    String? nomEtablissement,
    String? adresse,
    double? latitude,
    double? longitude,
    Object? telephone = _Undefined,
    String? email,
    bool? estActif,
    String? statutValidation,
    bool? urgences24h,
    int? capaciteLits,
    String? specialites,
    String? description,
    String? typeHopital,
  }) {
    return Hopital(
      id: id is int? ? id : this.id,
      nomEtablissement: nomEtablissement ?? this.nomEtablissement,
      adresse: adresse ?? this.adresse,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      telephone: telephone is String? ? telephone : this.telephone,
      email: email ?? this.email,
      estActif: estActif ?? this.estActif,
      statutValidation: statutValidation ?? this.statutValidation,
      urgences24h: urgences24h ?? this.urgences24h,
      capaciteLits: capaciteLits ?? this.capaciteLits,
      specialites: specialites ?? this.specialites,
      description: description ?? this.description,
      typeHopital: typeHopital ?? this.typeHopital,
    );
  }
}

class HopitalUpdateTable extends _i2.UpdateTable<HopitalTable> {
  HopitalUpdateTable(super.table);

  _i2.ColumnValue<String, String> nomEtablissement(String value) =>
      _i2.ColumnValue(
        table.nomEtablissement,
        value,
      );

  _i2.ColumnValue<String, String> adresse(String value) => _i2.ColumnValue(
    table.adresse,
    value,
  );

  _i2.ColumnValue<double, double> latitude(double value) => _i2.ColumnValue(
    table.latitude,
    value,
  );

  _i2.ColumnValue<double, double> longitude(double value) => _i2.ColumnValue(
    table.longitude,
    value,
  );

  _i2.ColumnValue<String, String> telephone(String? value) => _i2.ColumnValue(
    table.telephone,
    value,
  );

  _i2.ColumnValue<String, String> email(String value) => _i2.ColumnValue(
    table.email,
    value,
  );

  _i2.ColumnValue<bool, bool> estActif(bool value) => _i2.ColumnValue(
    table.estActif,
    value,
  );

  _i2.ColumnValue<String, String> statutValidation(String value) =>
      _i2.ColumnValue(
        table.statutValidation,
        value,
      );

  _i2.ColumnValue<bool, bool> urgences24h(bool value) => _i2.ColumnValue(
    table.urgences24h,
    value,
  );

  _i2.ColumnValue<int, int> capaciteLits(int value) => _i2.ColumnValue(
    table.capaciteLits,
    value,
  );

  _i2.ColumnValue<String, String> specialites(String value) => _i2.ColumnValue(
    table.specialites,
    value,
  );

  _i2.ColumnValue<String, String> description(String value) => _i2.ColumnValue(
    table.description,
    value,
  );

  _i2.ColumnValue<String, String> typeHopital(String value) => _i2.ColumnValue(
    table.typeHopital,
    value,
  );
}

class HopitalTable extends _i2.Table<int?> {
  HopitalTable({super.tableRelation}) : super(tableName: 'hopital') {
    updateTable = HopitalUpdateTable(this);
    nomEtablissement = _i2.ColumnString(
      'nomEtablissement',
      this,
    );
    adresse = _i2.ColumnString(
      'adresse',
      this,
    );
    latitude = _i2.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _i2.ColumnDouble(
      'longitude',
      this,
    );
    telephone = _i2.ColumnString(
      'telephone',
      this,
    );
    email = _i2.ColumnString(
      'email',
      this,
    );
    estActif = _i2.ColumnBool(
      'estActif',
      this,
      hasDefault: true,
    );
    statutValidation = _i2.ColumnString(
      'statut_validation',
      this,
      hasDefault: true,
      fieldName: 'statutValidation',
    );
    urgences24h = _i2.ColumnBool(
      'urgences_24h',
      this,
      fieldName: 'urgences24h',
    );
    capaciteLits = _i2.ColumnInt(
      'capacite_lits',
      this,
      fieldName: 'capaciteLits',
    );
    specialites = _i2.ColumnString(
      'specialites',
      this,
    );
    description = _i2.ColumnString(
      'description',
      this,
    );
    typeHopital = _i2.ColumnString(
      'type_hopital',
      this,
      fieldName: 'typeHopital',
    );
  }

  late final HopitalUpdateTable updateTable;

  late final _i2.ColumnString nomEtablissement;

  late final _i2.ColumnString adresse;

  late final _i2.ColumnDouble latitude;

  late final _i2.ColumnDouble longitude;

  late final _i2.ColumnString telephone;

  late final _i2.ColumnString email;

  late final _i2.ColumnBool estActif;

  late final _i2.ColumnString statutValidation;

  late final _i2.ColumnBool urgences24h;

  late final _i2.ColumnInt capaciteLits;

  late final _i2.ColumnString specialites;

  late final _i2.ColumnString description;

  late final _i2.ColumnString typeHopital;

  @override
  List<_i2.Column> get columns => [
    id,
    nomEtablissement,
    adresse,
    latitude,
    longitude,
    telephone,
    email,
    estActif,
    statutValidation,
    urgences24h,
    capaciteLits,
    specialites,
    description,
    typeHopital,
  ];
}

class HopitalInclude extends _i2.IncludeObject {
  HopitalInclude._();

  @override
  Map<String, _i2.Include?> get includes => {};

  @override
  _i2.Table<int?> get table => Hopital.t;
}

class HopitalIncludeList extends _i2.IncludeList {
  HopitalIncludeList._({
    _i2.WhereExpressionBuilder<HopitalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Hopital.t);
  }

  @override
  Map<String, _i2.Include?> get includes => include?.includes ?? {};

  @override
  _i2.Table<int?> get table => Hopital.t;
}

class HopitalRepository {
  const HopitalRepository._();

  /// Returns a list of [Hopital]s matching the given query parameters.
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
  Future<List<Hopital>> find(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<HopitalTable>? where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<HopitalTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<HopitalTable>? orderByList,
    _i2.Transaction? transaction,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Hopital>(
      where: where?.call(Hopital.t),
      orderBy: orderBy?.call(Hopital.t),
      orderByList: orderByList?.call(Hopital.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Hopital] matching the given query parameters.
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
  Future<Hopital?> findFirstRow(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<HopitalTable>? where,
    int? offset,
    _i2.OrderByBuilder<HopitalTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<HopitalTable>? orderByList,
    _i2.Transaction? transaction,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Hopital>(
      where: where?.call(Hopital.t),
      orderBy: orderBy?.call(Hopital.t),
      orderByList: orderByList?.call(Hopital.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Hopital] by its [id] or null if no such row exists.
  Future<Hopital?> findById(
    _i2.DatabaseSession session,
    int id, {
    _i2.Transaction? transaction,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Hopital>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Hopital]s in the list and returns the inserted rows.
  ///
  /// The returned [Hopital]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Hopital>> insert(
    _i2.DatabaseSession session,
    List<Hopital> rows, {
    _i2.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Hopital>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Hopital] and returns the inserted row.
  ///
  /// The returned [Hopital] will have its `id` field set.
  Future<Hopital> insertRow(
    _i2.DatabaseSession session,
    Hopital row, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.insertRow<Hopital>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Hopital]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Hopital>> update(
    _i2.DatabaseSession session,
    List<Hopital> rows, {
    _i2.ColumnSelections<HopitalTable>? columns,
    _i2.Transaction? transaction,
  }) async {
    return session.db.update<Hopital>(
      rows,
      columns: columns?.call(Hopital.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Hopital]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Hopital> updateRow(
    _i2.DatabaseSession session,
    Hopital row, {
    _i2.ColumnSelections<HopitalTable>? columns,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateRow<Hopital>(
      row,
      columns: columns?.call(Hopital.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Hopital] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Hopital?> updateById(
    _i2.DatabaseSession session,
    int id, {
    required _i2.ColumnValueListBuilder<HopitalUpdateTable> columnValues,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateById<Hopital>(
      id,
      columnValues: columnValues(Hopital.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Hopital]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Hopital>> updateWhere(
    _i2.DatabaseSession session, {
    required _i2.ColumnValueListBuilder<HopitalUpdateTable> columnValues,
    required _i2.WhereExpressionBuilder<HopitalTable> where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<HopitalTable>? orderBy,
    _i2.OrderByListBuilder<HopitalTable>? orderByList,
    bool orderDescending = false,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Hopital>(
      columnValues: columnValues(Hopital.t.updateTable),
      where: where(Hopital.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Hopital.t),
      orderByList: orderByList?.call(Hopital.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Hopital]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Hopital>> delete(
    _i2.DatabaseSession session,
    List<Hopital> rows, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.delete<Hopital>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Hopital].
  Future<Hopital> deleteRow(
    _i2.DatabaseSession session,
    Hopital row, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Hopital>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Hopital>> deleteWhere(
    _i2.DatabaseSession session, {
    required _i2.WhereExpressionBuilder<HopitalTable> where,
    _i2.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Hopital>(
      where: where(Hopital.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<HopitalTable>? where,
    int? limit,
    _i2.Transaction? transaction,
  }) async {
    return session.db.count<Hopital>(
      where: where?.call(Hopital.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Hopital] rows matching the [where] expression.
  Future<void> lockRows(
    _i2.DatabaseSession session, {
    required _i2.WhereExpressionBuilder<HopitalTable> where,
    required _i2.LockMode lockMode,
    required _i2.Transaction transaction,
    _i2.LockBehavior lockBehavior = _i2.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Hopital>(
      where: where(Hopital.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
