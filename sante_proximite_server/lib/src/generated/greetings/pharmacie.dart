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

abstract class Pharmacie extends _i1.StructureDeSante
    implements _i2.TableRow<int?>, _i2.ProtocolSerialization {
  Pharmacie._({
    this.id,
    required super.nomEtablissement,
    required super.adresse,
    required super.latitude,
    required super.longitude,
    super.telephone,
    required super.email,
    super.estActif,
    super.statutValidation,
    required this.pharmacieDeGarde,
    required this.statutOuverture,
    required this.numeroLicence,
  });

  factory Pharmacie({
    int? id,
    required String nomEtablissement,
    required String adresse,
    required double latitude,
    required double longitude,
    String? telephone,
    required String email,
    bool? estActif,
    String? statutValidation,
    required bool pharmacieDeGarde,
    required bool statutOuverture,
    required String numeroLicence,
  }) = _PharmacieImpl;

  factory Pharmacie.fromJson(Map<String, dynamic> jsonSerialization) {
    return Pharmacie(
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
      pharmacieDeGarde: _i2.BoolJsonExtension.fromJson(
        jsonSerialization['pharmacieDeGarde'],
      ),
      statutOuverture: _i2.BoolJsonExtension.fromJson(
        jsonSerialization['statutOuverture'],
      ),
      numeroLicence: jsonSerialization['numeroLicence'] as String,
    );
  }

  static final t = PharmacieTable();

  static const db = PharmacieRepository._();

  @override
  int? id;

  bool pharmacieDeGarde;

  bool statutOuverture;

  String numeroLicence;

  @override
  _i2.Table<int?> get table => t;

  /// Returns a shallow copy of this [Pharmacie]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  Pharmacie copyWith({
    int? id,
    String? nomEtablissement,
    String? adresse,
    double? latitude,
    double? longitude,
    Object? telephone,
    String? email,
    bool? estActif,
    String? statutValidation,
    bool? pharmacieDeGarde,
    bool? statutOuverture,
    String? numeroLicence,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Pharmacie',
      if (id != null) 'id': id,
      'nomEtablissement': nomEtablissement,
      'adresse': adresse,
      'latitude': latitude,
      'longitude': longitude,
      if (telephone != null) 'telephone': telephone,
      'email': email,
      'estActif': estActif,
      'statutValidation': statutValidation,
      'pharmacieDeGarde': pharmacieDeGarde,
      'statutOuverture': statutOuverture,
      'numeroLicence': numeroLicence,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Pharmacie',
      if (id != null) 'id': id,
      'nomEtablissement': nomEtablissement,
      'adresse': adresse,
      'latitude': latitude,
      'longitude': longitude,
      if (telephone != null) 'telephone': telephone,
      'email': email,
      'estActif': estActif,
      'statutValidation': statutValidation,
      'pharmacieDeGarde': pharmacieDeGarde,
      'statutOuverture': statutOuverture,
      'numeroLicence': numeroLicence,
    };
  }

  static PharmacieInclude include() {
    return PharmacieInclude._();
  }

  static PharmacieIncludeList includeList({
    _i2.WhereExpressionBuilder<PharmacieTable>? where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<PharmacieTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<PharmacieTable>? orderByList,
    PharmacieInclude? include,
  }) {
    return PharmacieIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pharmacie.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Pharmacie.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PharmacieImpl extends Pharmacie {
  _PharmacieImpl({
    int? id,
    required String nomEtablissement,
    required String adresse,
    required double latitude,
    required double longitude,
    String? telephone,
    required String email,
    bool? estActif,
    String? statutValidation,
    required bool pharmacieDeGarde,
    required bool statutOuverture,
    required String numeroLicence,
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
         pharmacieDeGarde: pharmacieDeGarde,
         statutOuverture: statutOuverture,
         numeroLicence: numeroLicence,
       );

  /// Returns a shallow copy of this [Pharmacie]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  Pharmacie copyWith({
    Object? id = _Undefined,
    String? nomEtablissement,
    String? adresse,
    double? latitude,
    double? longitude,
    Object? telephone = _Undefined,
    String? email,
    bool? estActif,
    String? statutValidation,
    bool? pharmacieDeGarde,
    bool? statutOuverture,
    String? numeroLicence,
  }) {
    return Pharmacie(
      id: id is int? ? id : this.id,
      nomEtablissement: nomEtablissement ?? this.nomEtablissement,
      adresse: adresse ?? this.adresse,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      telephone: telephone is String? ? telephone : this.telephone,
      email: email ?? this.email,
      estActif: estActif ?? this.estActif,
      statutValidation: statutValidation ?? this.statutValidation,
      pharmacieDeGarde: pharmacieDeGarde ?? this.pharmacieDeGarde,
      statutOuverture: statutOuverture ?? this.statutOuverture,
      numeroLicence: numeroLicence ?? this.numeroLicence,
    );
  }
}

class PharmacieUpdateTable extends _i2.UpdateTable<PharmacieTable> {
  PharmacieUpdateTable(super.table);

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

  _i2.ColumnValue<bool, bool> pharmacieDeGarde(bool value) => _i2.ColumnValue(
    table.pharmacieDeGarde,
    value,
  );

  _i2.ColumnValue<bool, bool> statutOuverture(bool value) => _i2.ColumnValue(
    table.statutOuverture,
    value,
  );

  _i2.ColumnValue<String, String> numeroLicence(String value) =>
      _i2.ColumnValue(
        table.numeroLicence,
        value,
      );
}

class PharmacieTable extends _i2.Table<int?> {
  PharmacieTable({super.tableRelation}) : super(tableName: 'pharmacie') {
    updateTable = PharmacieUpdateTable(this);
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
    pharmacieDeGarde = _i2.ColumnBool(
      'pharmacie_de_garde',
      this,
      fieldName: 'pharmacieDeGarde',
    );
    statutOuverture = _i2.ColumnBool(
      'statut_ouverture',
      this,
      fieldName: 'statutOuverture',
    );
    numeroLicence = _i2.ColumnString(
      'numero_licence',
      this,
      fieldName: 'numeroLicence',
    );
  }

  late final PharmacieUpdateTable updateTable;

  late final _i2.ColumnString nomEtablissement;

  late final _i2.ColumnString adresse;

  late final _i2.ColumnDouble latitude;

  late final _i2.ColumnDouble longitude;

  late final _i2.ColumnString telephone;

  late final _i2.ColumnString email;

  late final _i2.ColumnBool estActif;

  late final _i2.ColumnString statutValidation;

  late final _i2.ColumnBool pharmacieDeGarde;

  late final _i2.ColumnBool statutOuverture;

  late final _i2.ColumnString numeroLicence;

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
    pharmacieDeGarde,
    statutOuverture,
    numeroLicence,
  ];
}

class PharmacieInclude extends _i2.IncludeObject {
  PharmacieInclude._();

  @override
  Map<String, _i2.Include?> get includes => {};

  @override
  _i2.Table<int?> get table => Pharmacie.t;
}

class PharmacieIncludeList extends _i2.IncludeList {
  PharmacieIncludeList._({
    _i2.WhereExpressionBuilder<PharmacieTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Pharmacie.t);
  }

  @override
  Map<String, _i2.Include?> get includes => include?.includes ?? {};

  @override
  _i2.Table<int?> get table => Pharmacie.t;
}

class PharmacieRepository {
  const PharmacieRepository._();

  /// Returns a list of [Pharmacie]s matching the given query parameters.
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
  Future<List<Pharmacie>> find(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<PharmacieTable>? where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<PharmacieTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<PharmacieTable>? orderByList,
    _i2.Transaction? transaction,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Pharmacie>(
      where: where?.call(Pharmacie.t),
      orderBy: orderBy?.call(Pharmacie.t),
      orderByList: orderByList?.call(Pharmacie.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Pharmacie] matching the given query parameters.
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
  Future<Pharmacie?> findFirstRow(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<PharmacieTable>? where,
    int? offset,
    _i2.OrderByBuilder<PharmacieTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<PharmacieTable>? orderByList,
    _i2.Transaction? transaction,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Pharmacie>(
      where: where?.call(Pharmacie.t),
      orderBy: orderBy?.call(Pharmacie.t),
      orderByList: orderByList?.call(Pharmacie.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Pharmacie] by its [id] or null if no such row exists.
  Future<Pharmacie?> findById(
    _i2.DatabaseSession session,
    int id, {
    _i2.Transaction? transaction,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Pharmacie>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Pharmacie]s in the list and returns the inserted rows.
  ///
  /// The returned [Pharmacie]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Pharmacie>> insert(
    _i2.DatabaseSession session,
    List<Pharmacie> rows, {
    _i2.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Pharmacie>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Pharmacie] and returns the inserted row.
  ///
  /// The returned [Pharmacie] will have its `id` field set.
  Future<Pharmacie> insertRow(
    _i2.DatabaseSession session,
    Pharmacie row, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.insertRow<Pharmacie>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Pharmacie]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Pharmacie>> update(
    _i2.DatabaseSession session,
    List<Pharmacie> rows, {
    _i2.ColumnSelections<PharmacieTable>? columns,
    _i2.Transaction? transaction,
  }) async {
    return session.db.update<Pharmacie>(
      rows,
      columns: columns?.call(Pharmacie.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Pharmacie]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Pharmacie> updateRow(
    _i2.DatabaseSession session,
    Pharmacie row, {
    _i2.ColumnSelections<PharmacieTable>? columns,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateRow<Pharmacie>(
      row,
      columns: columns?.call(Pharmacie.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Pharmacie] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Pharmacie?> updateById(
    _i2.DatabaseSession session,
    int id, {
    required _i2.ColumnValueListBuilder<PharmacieUpdateTable> columnValues,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateById<Pharmacie>(
      id,
      columnValues: columnValues(Pharmacie.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Pharmacie]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Pharmacie>> updateWhere(
    _i2.DatabaseSession session, {
    required _i2.ColumnValueListBuilder<PharmacieUpdateTable> columnValues,
    required _i2.WhereExpressionBuilder<PharmacieTable> where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<PharmacieTable>? orderBy,
    _i2.OrderByListBuilder<PharmacieTable>? orderByList,
    bool orderDescending = false,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Pharmacie>(
      columnValues: columnValues(Pharmacie.t.updateTable),
      where: where(Pharmacie.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pharmacie.t),
      orderByList: orderByList?.call(Pharmacie.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Pharmacie]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Pharmacie>> delete(
    _i2.DatabaseSession session,
    List<Pharmacie> rows, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.delete<Pharmacie>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Pharmacie].
  Future<Pharmacie> deleteRow(
    _i2.DatabaseSession session,
    Pharmacie row, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Pharmacie>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Pharmacie>> deleteWhere(
    _i2.DatabaseSession session, {
    required _i2.WhereExpressionBuilder<PharmacieTable> where,
    _i2.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Pharmacie>(
      where: where(Pharmacie.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<PharmacieTable>? where,
    int? limit,
    _i2.Transaction? transaction,
  }) async {
    return session.db.count<Pharmacie>(
      where: where?.call(Pharmacie.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Pharmacie] rows matching the [where] expression.
  Future<void> lockRows(
    _i2.DatabaseSession session, {
    required _i2.WhereExpressionBuilder<PharmacieTable> where,
    required _i2.LockMode lockMode,
    required _i2.Transaction transaction,
    _i2.LockBehavior lockBehavior = _i2.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Pharmacie>(
      where: where(Pharmacie.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
