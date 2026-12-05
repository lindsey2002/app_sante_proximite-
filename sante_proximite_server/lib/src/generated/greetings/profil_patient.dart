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
import '../greetings/user.dart' as _i2;
import 'package:sante_proximite_server/src/generated/protocol.dart' as _i3;

abstract class ProfilPatient
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ProfilPatient._({
    this.id,
    required this.nomPatient,
    required this.prenomPatient,
    required this.lienParente,
    required this.dateNaissance,
    this.telephone,
    required this.adresse,
    this.groupeSanguin,
    required this.userId,
    this.user,
  });

  factory ProfilPatient({
    int? id,
    required String nomPatient,
    required String prenomPatient,
    required String lienParente,
    required DateTime dateNaissance,
    String? telephone,
    required String adresse,
    String? groupeSanguin,
    required int userId,
    _i2.User? user,
  }) = _ProfilPatientImpl;

  factory ProfilPatient.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfilPatient(
      id: jsonSerialization['id'] as int?,
      nomPatient: jsonSerialization['nomPatient'] as String,
      prenomPatient: jsonSerialization['prenomPatient'] as String,
      lienParente: jsonSerialization['lienParente'] as String,
      dateNaissance: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateNaissance'],
      ),
      telephone: jsonSerialization['telephone'] as String?,
      adresse: jsonSerialization['adresse'] as String,
      groupeSanguin: jsonSerialization['groupeSanguin'] as String?,
      userId: jsonSerialization['userId'] as int,
      user: jsonSerialization['user'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.User>(jsonSerialization['user']),
    );
  }

  static final t = ProfilPatientTable();

  static const db = ProfilPatientRepository._();

  @override
  int? id;

  String nomPatient;

  String prenomPatient;

  String lienParente;

  DateTime dateNaissance;

  String? telephone;

  String adresse;

  String? groupeSanguin;

  int userId;

  _i2.User? user;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProfilPatient]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ProfilPatient copyWith({
    int? id,
    String? nomPatient,
    String? prenomPatient,
    String? lienParente,
    DateTime? dateNaissance,
    String? telephone,
    String? adresse,
    String? groupeSanguin,
    int? userId,
    _i2.User? user,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfilPatient',
      if (id != null) 'id': id,
      'nomPatient': nomPatient,
      'prenomPatient': prenomPatient,
      'lienParente': lienParente,
      'dateNaissance': dateNaissance.toJson(),
      if (telephone != null) 'telephone': telephone,
      'adresse': adresse,
      if (groupeSanguin != null) 'groupeSanguin': groupeSanguin,
      'userId': userId,
      if (user != null) 'user': user?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfilPatient',
      if (id != null) 'id': id,
      'nomPatient': nomPatient,
      'prenomPatient': prenomPatient,
      'lienParente': lienParente,
      'dateNaissance': dateNaissance.toJson(),
      if (telephone != null) 'telephone': telephone,
      'adresse': adresse,
      if (groupeSanguin != null) 'groupeSanguin': groupeSanguin,
      'userId': userId,
      if (user != null) 'user': user?.toJsonForProtocol(),
    };
  }

  static ProfilPatientInclude include({_i2.UserInclude? user}) {
    return ProfilPatientInclude._(user: user);
  }

  static ProfilPatientIncludeList includeList({
    _i1.WhereExpressionBuilder<ProfilPatientTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ProfilPatientTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ProfilPatientTable>? orderByList,
    ProfilPatientInclude? include,
  }) {
    return ProfilPatientIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProfilPatient.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ProfilPatient.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfilPatientImpl extends ProfilPatient {
  _ProfilPatientImpl({
    int? id,
    required String nomPatient,
    required String prenomPatient,
    required String lienParente,
    required DateTime dateNaissance,
    String? telephone,
    required String adresse,
    String? groupeSanguin,
    required int userId,
    _i2.User? user,
  }) : super._(
         id: id,
         nomPatient: nomPatient,
         prenomPatient: prenomPatient,
         lienParente: lienParente,
         dateNaissance: dateNaissance,
         telephone: telephone,
         adresse: adresse,
         groupeSanguin: groupeSanguin,
         userId: userId,
         user: user,
       );

  /// Returns a shallow copy of this [ProfilPatient]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ProfilPatient copyWith({
    Object? id = _Undefined,
    String? nomPatient,
    String? prenomPatient,
    String? lienParente,
    DateTime? dateNaissance,
    Object? telephone = _Undefined,
    String? adresse,
    Object? groupeSanguin = _Undefined,
    int? userId,
    Object? user = _Undefined,
  }) {
    return ProfilPatient(
      id: id is int? ? id : this.id,
      nomPatient: nomPatient ?? this.nomPatient,
      prenomPatient: prenomPatient ?? this.prenomPatient,
      lienParente: lienParente ?? this.lienParente,
      dateNaissance: dateNaissance ?? this.dateNaissance,
      telephone: telephone is String? ? telephone : this.telephone,
      adresse: adresse ?? this.adresse,
      groupeSanguin: groupeSanguin is String?
          ? groupeSanguin
          : this.groupeSanguin,
      userId: userId ?? this.userId,
      user: user is _i2.User? ? user : this.user?.copyWith(),
    );
  }
}

class ProfilPatientUpdateTable extends _i1.UpdateTable<ProfilPatientTable> {
  ProfilPatientUpdateTable(super.table);

  _i1.ColumnValue<String, String> nomPatient(String value) => _i1.ColumnValue(
    table.nomPatient,
    value,
  );

  _i1.ColumnValue<String, String> prenomPatient(String value) =>
      _i1.ColumnValue(
        table.prenomPatient,
        value,
      );

  _i1.ColumnValue<String, String> lienParente(String value) => _i1.ColumnValue(
    table.lienParente,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> dateNaissance(DateTime value) =>
      _i1.ColumnValue(
        table.dateNaissance,
        value,
      );

  _i1.ColumnValue<String, String> telephone(String? value) => _i1.ColumnValue(
    table.telephone,
    value,
  );

  _i1.ColumnValue<String, String> adresse(String value) => _i1.ColumnValue(
    table.adresse,
    value,
  );

  _i1.ColumnValue<String, String> groupeSanguin(String? value) =>
      _i1.ColumnValue(
        table.groupeSanguin,
        value,
      );

  _i1.ColumnValue<int, int> userId(int value) => _i1.ColumnValue(
    table.userId,
    value,
  );
}

class ProfilPatientTable extends _i1.Table<int?> {
  ProfilPatientTable({super.tableRelation})
    : super(tableName: 'profil_patient') {
    updateTable = ProfilPatientUpdateTable(this);
    nomPatient = _i1.ColumnString(
      'nom_patient',
      this,
      fieldName: 'nomPatient',
    );
    prenomPatient = _i1.ColumnString(
      'prenom_patient',
      this,
      fieldName: 'prenomPatient',
    );
    lienParente = _i1.ColumnString(
      'lienParente',
      this,
    );
    dateNaissance = _i1.ColumnDateTime(
      'dateNaissance',
      this,
    );
    telephone = _i1.ColumnString(
      'telephone',
      this,
    );
    adresse = _i1.ColumnString(
      'adresse',
      this,
    );
    groupeSanguin = _i1.ColumnString(
      'groupe_sanguin',
      this,
      fieldName: 'groupeSanguin',
    );
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
  }

  late final ProfilPatientUpdateTable updateTable;

  late final _i1.ColumnString nomPatient;

  late final _i1.ColumnString prenomPatient;

  late final _i1.ColumnString lienParente;

  late final _i1.ColumnDateTime dateNaissance;

  late final _i1.ColumnString telephone;

  late final _i1.ColumnString adresse;

  late final _i1.ColumnString groupeSanguin;

  late final _i1.ColumnInt userId;

  _i2.UserTable? _user;

  _i2.UserTable get user {
    if (_user != null) return _user!;
    _user = _i1.createRelationTable(
      relationFieldName: 'user',
      field: ProfilPatient.t.userId,
      foreignField: _i2.User.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.UserTable(tableRelation: foreignTableRelation),
    );
    return _user!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    nomPatient,
    prenomPatient,
    lienParente,
    dateNaissance,
    telephone,
    adresse,
    groupeSanguin,
    userId,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'user') {
      return user;
    }
    return null;
  }
}

class ProfilPatientInclude extends _i1.IncludeObject {
  ProfilPatientInclude._({_i2.UserInclude? user}) {
    _user = user;
  }

  _i2.UserInclude? _user;

  @override
  Map<String, _i1.Include?> get includes => {'user': _user};

  @override
  _i1.Table<int?> get table => ProfilPatient.t;
}

class ProfilPatientIncludeList extends _i1.IncludeList {
  ProfilPatientIncludeList._({
    _i1.WhereExpressionBuilder<ProfilPatientTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProfilPatient.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ProfilPatient.t;
}

class ProfilPatientRepository {
  const ProfilPatientRepository._();

  final attachRow = const ProfilPatientAttachRowRepository._();

  /// Returns a list of [ProfilPatient]s matching the given query parameters.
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
  Future<List<ProfilPatient>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ProfilPatientTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ProfilPatientTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ProfilPatientTable>? orderByList,
    _i1.Transaction? transaction,
    ProfilPatientInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProfilPatient>(
      where: where?.call(ProfilPatient.t),
      orderBy: orderBy?.call(ProfilPatient.t),
      orderByList: orderByList?.call(ProfilPatient.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProfilPatient] matching the given query parameters.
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
  Future<ProfilPatient?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ProfilPatientTable>? where,
    int? offset,
    _i1.OrderByBuilder<ProfilPatientTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ProfilPatientTable>? orderByList,
    _i1.Transaction? transaction,
    ProfilPatientInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProfilPatient>(
      where: where?.call(ProfilPatient.t),
      orderBy: orderBy?.call(ProfilPatient.t),
      orderByList: orderByList?.call(ProfilPatient.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProfilPatient] by its [id] or null if no such row exists.
  Future<ProfilPatient?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    ProfilPatientInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProfilPatient>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProfilPatient]s in the list and returns the inserted rows.
  ///
  /// The returned [ProfilPatient]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<ProfilPatient>> insert(
    _i1.DatabaseSession session,
    List<ProfilPatient> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<ProfilPatient>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [ProfilPatient] and returns the inserted row.
  ///
  /// The returned [ProfilPatient] will have its `id` field set.
  Future<ProfilPatient> insertRow(
    _i1.DatabaseSession session,
    ProfilPatient row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProfilPatient>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ProfilPatient]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ProfilPatient>> update(
    _i1.DatabaseSession session,
    List<ProfilPatient> rows, {
    _i1.ColumnSelections<ProfilPatientTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ProfilPatient>(
      rows,
      columns: columns?.call(ProfilPatient.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProfilPatient]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProfilPatient> updateRow(
    _i1.DatabaseSession session,
    ProfilPatient row, {
    _i1.ColumnSelections<ProfilPatientTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProfilPatient>(
      row,
      columns: columns?.call(ProfilPatient.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProfilPatient] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProfilPatient?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ProfilPatientUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ProfilPatient>(
      id,
      columnValues: columnValues(ProfilPatient.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProfilPatient]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ProfilPatient>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ProfilPatientUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ProfilPatientTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ProfilPatientTable>? orderBy,
    _i1.OrderByListBuilder<ProfilPatientTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ProfilPatient>(
      columnValues: columnValues(ProfilPatient.t.updateTable),
      where: where(ProfilPatient.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProfilPatient.t),
      orderByList: orderByList?.call(ProfilPatient.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ProfilPatient]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ProfilPatient>> delete(
    _i1.DatabaseSession session,
    List<ProfilPatient> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ProfilPatient>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ProfilPatient].
  Future<ProfilPatient> deleteRow(
    _i1.DatabaseSession session,
    ProfilPatient row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProfilPatient>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ProfilPatient>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ProfilPatientTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ProfilPatient>(
      where: where(ProfilPatient.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ProfilPatientTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ProfilPatient>(
      where: where?.call(ProfilPatient.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProfilPatient] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ProfilPatientTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProfilPatient>(
      where: where(ProfilPatient.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ProfilPatientAttachRowRepository {
  const ProfilPatientAttachRowRepository._();

  /// Creates a relation between the given [ProfilPatient] and [User]
  /// by setting the [ProfilPatient]'s foreign key `userId` to refer to the [User].
  Future<void> user(
    _i1.DatabaseSession session,
    ProfilPatient profilPatient,
    _i2.User user, {
    _i1.Transaction? transaction,
  }) async {
    if (profilPatient.id == null) {
      throw ArgumentError.notNull('profilPatient.id');
    }
    if (user.id == null) {
      throw ArgumentError.notNull('user.id');
    }

    var $profilPatient = profilPatient.copyWith(userId: user.id);
    await session.db.updateRow<ProfilPatient>(
      $profilPatient,
      columns: [ProfilPatient.t.userId],
      transaction: transaction,
    );
  }
}
