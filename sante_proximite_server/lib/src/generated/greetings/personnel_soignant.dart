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
import '../greetings/hopital.dart' as _i3;
import '../greetings/pharmacie.dart' as _i4;
import 'package:sante_proximite_server/src/generated/protocol.dart' as _i5;

abstract class PersonnelSoignant
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  PersonnelSoignant._({
    this.id,
    required this.matricule,
    required this.specialite,
    required this.role,
    required this.userId,
    this.user,
    this.hopitalId,
    this.hopital,
    this.pharmacieId,
    this.pharmacie,
  });

  factory PersonnelSoignant({
    int? id,
    required String matricule,
    required String specialite,
    required String role,
    required int userId,
    _i2.User? user,
    int? hopitalId,
    _i3.Hopital? hopital,
    int? pharmacieId,
    _i4.Pharmacie? pharmacie,
  }) = _PersonnelSoignantImpl;

  factory PersonnelSoignant.fromJson(Map<String, dynamic> jsonSerialization) {
    return PersonnelSoignant(
      id: jsonSerialization['id'] as int?,
      matricule: jsonSerialization['matricule'] as String,
      specialite: jsonSerialization['specialite'] as String,
      role: jsonSerialization['role'] as String,
      userId: jsonSerialization['userId'] as int,
      user: jsonSerialization['user'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.User>(jsonSerialization['user']),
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

  static final t = PersonnelSoignantTable();

  static const db = PersonnelSoignantRepository._();

  @override
  int? id;

  String matricule;

  String specialite;

  String role;

  int userId;

  _i2.User? user;

  int? hopitalId;

  _i3.Hopital? hopital;

  int? pharmacieId;

  _i4.Pharmacie? pharmacie;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [PersonnelSoignant]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PersonnelSoignant copyWith({
    int? id,
    String? matricule,
    String? specialite,
    String? role,
    int? userId,
    _i2.User? user,
    int? hopitalId,
    _i3.Hopital? hopital,
    int? pharmacieId,
    _i4.Pharmacie? pharmacie,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PersonnelSoignant',
      if (id != null) 'id': id,
      'matricule': matricule,
      'specialite': specialite,
      'role': role,
      'userId': userId,
      if (user != null) 'user': user?.toJson(),
      if (hopitalId != null) 'hopitalId': hopitalId,
      if (hopital != null) 'hopital': hopital?.toJson(),
      if (pharmacieId != null) 'pharmacieId': pharmacieId,
      if (pharmacie != null) 'pharmacie': pharmacie?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PersonnelSoignant',
      if (id != null) 'id': id,
      'matricule': matricule,
      'specialite': specialite,
      'role': role,
      'userId': userId,
      if (user != null) 'user': user?.toJsonForProtocol(),
      if (hopitalId != null) 'hopitalId': hopitalId,
      if (hopital != null) 'hopital': hopital?.toJsonForProtocol(),
      if (pharmacieId != null) 'pharmacieId': pharmacieId,
      if (pharmacie != null) 'pharmacie': pharmacie?.toJsonForProtocol(),
    };
  }

  static PersonnelSoignantInclude include({
    _i2.UserInclude? user,
    _i3.HopitalInclude? hopital,
    _i4.PharmacieInclude? pharmacie,
  }) {
    return PersonnelSoignantInclude._(
      user: user,
      hopital: hopital,
      pharmacie: pharmacie,
    );
  }

  static PersonnelSoignantIncludeList includeList({
    _i1.WhereExpressionBuilder<PersonnelSoignantTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PersonnelSoignantTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PersonnelSoignantTable>? orderByList,
    PersonnelSoignantInclude? include,
  }) {
    return PersonnelSoignantIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PersonnelSoignant.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(PersonnelSoignant.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PersonnelSoignantImpl extends PersonnelSoignant {
  _PersonnelSoignantImpl({
    int? id,
    required String matricule,
    required String specialite,
    required String role,
    required int userId,
    _i2.User? user,
    int? hopitalId,
    _i3.Hopital? hopital,
    int? pharmacieId,
    _i4.Pharmacie? pharmacie,
  }) : super._(
         id: id,
         matricule: matricule,
         specialite: specialite,
         role: role,
         userId: userId,
         user: user,
         hopitalId: hopitalId,
         hopital: hopital,
         pharmacieId: pharmacieId,
         pharmacie: pharmacie,
       );

  /// Returns a shallow copy of this [PersonnelSoignant]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PersonnelSoignant copyWith({
    Object? id = _Undefined,
    String? matricule,
    String? specialite,
    String? role,
    int? userId,
    Object? user = _Undefined,
    Object? hopitalId = _Undefined,
    Object? hopital = _Undefined,
    Object? pharmacieId = _Undefined,
    Object? pharmacie = _Undefined,
  }) {
    return PersonnelSoignant(
      id: id is int? ? id : this.id,
      matricule: matricule ?? this.matricule,
      specialite: specialite ?? this.specialite,
      role: role ?? this.role,
      userId: userId ?? this.userId,
      user: user is _i2.User? ? user : this.user?.copyWith(),
      hopitalId: hopitalId is int? ? hopitalId : this.hopitalId,
      hopital: hopital is _i3.Hopital? ? hopital : this.hopital?.copyWith(),
      pharmacieId: pharmacieId is int? ? pharmacieId : this.pharmacieId,
      pharmacie: pharmacie is _i4.Pharmacie?
          ? pharmacie
          : this.pharmacie?.copyWith(),
    );
  }
}

class PersonnelSoignantUpdateTable
    extends _i1.UpdateTable<PersonnelSoignantTable> {
  PersonnelSoignantUpdateTable(super.table);

  _i1.ColumnValue<String, String> matricule(String value) => _i1.ColumnValue(
    table.matricule,
    value,
  );

  _i1.ColumnValue<String, String> specialite(String value) => _i1.ColumnValue(
    table.specialite,
    value,
  );

  _i1.ColumnValue<String, String> role(String value) => _i1.ColumnValue(
    table.role,
    value,
  );

  _i1.ColumnValue<int, int> userId(int value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<int, int> hopitalId(int? value) => _i1.ColumnValue(
    table.hopitalId,
    value,
  );

  _i1.ColumnValue<int, int> pharmacieId(int? value) => _i1.ColumnValue(
    table.pharmacieId,
    value,
  );
}

class PersonnelSoignantTable extends _i1.Table<int?> {
  PersonnelSoignantTable({super.tableRelation})
    : super(tableName: 'personnel_soignant') {
    updateTable = PersonnelSoignantUpdateTable(this);
    matricule = _i1.ColumnString(
      'matricule',
      this,
    );
    specialite = _i1.ColumnString(
      'specialite',
      this,
    );
    role = _i1.ColumnString(
      'role',
      this,
    );
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    hopitalId = _i1.ColumnInt(
      'hopitalId',
      this,
    );
    pharmacieId = _i1.ColumnInt(
      'pharmacieId',
      this,
    );
  }

  late final PersonnelSoignantUpdateTable updateTable;

  late final _i1.ColumnString matricule;

  late final _i1.ColumnString specialite;

  late final _i1.ColumnString role;

  late final _i1.ColumnInt userId;

  _i2.UserTable? _user;

  late final _i1.ColumnInt hopitalId;

  _i3.HopitalTable? _hopital;

  late final _i1.ColumnInt pharmacieId;

  _i4.PharmacieTable? _pharmacie;

  _i2.UserTable get user {
    if (_user != null) return _user!;
    _user = _i1.createRelationTable(
      relationFieldName: 'user',
      field: PersonnelSoignant.t.userId,
      foreignField: _i2.User.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.UserTable(tableRelation: foreignTableRelation),
    );
    return _user!;
  }

  _i3.HopitalTable get hopital {
    if (_hopital != null) return _hopital!;
    _hopital = _i1.createRelationTable(
      relationFieldName: 'hopital',
      field: PersonnelSoignant.t.hopitalId,
      foreignField: _i3.Hopital.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.HopitalTable(tableRelation: foreignTableRelation),
    );
    return _hopital!;
  }

  _i4.PharmacieTable get pharmacie {
    if (_pharmacie != null) return _pharmacie!;
    _pharmacie = _i1.createRelationTable(
      relationFieldName: 'pharmacie',
      field: PersonnelSoignant.t.pharmacieId,
      foreignField: _i4.Pharmacie.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i4.PharmacieTable(tableRelation: foreignTableRelation),
    );
    return _pharmacie!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    matricule,
    specialite,
    role,
    userId,
    hopitalId,
    pharmacieId,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'user') {
      return user;
    }
    if (relationField == 'hopital') {
      return hopital;
    }
    if (relationField == 'pharmacie') {
      return pharmacie;
    }
    return null;
  }
}

class PersonnelSoignantInclude extends _i1.IncludeObject {
  PersonnelSoignantInclude._({
    _i2.UserInclude? user,
    _i3.HopitalInclude? hopital,
    _i4.PharmacieInclude? pharmacie,
  }) {
    _user = user;
    _hopital = hopital;
    _pharmacie = pharmacie;
  }

  _i2.UserInclude? _user;

  _i3.HopitalInclude? _hopital;

  _i4.PharmacieInclude? _pharmacie;

  @override
  Map<String, _i1.Include?> get includes => {
    'user': _user,
    'hopital': _hopital,
    'pharmacie': _pharmacie,
  };

  @override
  _i1.Table<int?> get table => PersonnelSoignant.t;
}

class PersonnelSoignantIncludeList extends _i1.IncludeList {
  PersonnelSoignantIncludeList._({
    _i1.WhereExpressionBuilder<PersonnelSoignantTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PersonnelSoignant.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => PersonnelSoignant.t;
}

class PersonnelSoignantRepository {
  const PersonnelSoignantRepository._();

  final attachRow = const PersonnelSoignantAttachRowRepository._();

  final detachRow = const PersonnelSoignantDetachRowRepository._();

  /// Returns a list of [PersonnelSoignant]s matching the given query parameters.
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
  Future<List<PersonnelSoignant>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PersonnelSoignantTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PersonnelSoignantTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PersonnelSoignantTable>? orderByList,
    _i1.Transaction? transaction,
    PersonnelSoignantInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PersonnelSoignant>(
      where: where?.call(PersonnelSoignant.t),
      orderBy: orderBy?.call(PersonnelSoignant.t),
      orderByList: orderByList?.call(PersonnelSoignant.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [PersonnelSoignant] matching the given query parameters.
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
  Future<PersonnelSoignant?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PersonnelSoignantTable>? where,
    int? offset,
    _i1.OrderByBuilder<PersonnelSoignantTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PersonnelSoignantTable>? orderByList,
    _i1.Transaction? transaction,
    PersonnelSoignantInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PersonnelSoignant>(
      where: where?.call(PersonnelSoignant.t),
      orderBy: orderBy?.call(PersonnelSoignant.t),
      orderByList: orderByList?.call(PersonnelSoignant.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PersonnelSoignant] by its [id] or null if no such row exists.
  Future<PersonnelSoignant?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    PersonnelSoignantInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PersonnelSoignant>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PersonnelSoignant]s in the list and returns the inserted rows.
  ///
  /// The returned [PersonnelSoignant]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<PersonnelSoignant>> insert(
    _i1.DatabaseSession session,
    List<PersonnelSoignant> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<PersonnelSoignant>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [PersonnelSoignant] and returns the inserted row.
  ///
  /// The returned [PersonnelSoignant] will have its `id` field set.
  Future<PersonnelSoignant> insertRow(
    _i1.DatabaseSession session,
    PersonnelSoignant row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<PersonnelSoignant>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [PersonnelSoignant]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<PersonnelSoignant>> update(
    _i1.DatabaseSession session,
    List<PersonnelSoignant> rows, {
    _i1.ColumnSelections<PersonnelSoignantTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<PersonnelSoignant>(
      rows,
      columns: columns?.call(PersonnelSoignant.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PersonnelSoignant]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PersonnelSoignant> updateRow(
    _i1.DatabaseSession session,
    PersonnelSoignant row, {
    _i1.ColumnSelections<PersonnelSoignantTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<PersonnelSoignant>(
      row,
      columns: columns?.call(PersonnelSoignant.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PersonnelSoignant] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PersonnelSoignant?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<PersonnelSoignantUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<PersonnelSoignant>(
      id,
      columnValues: columnValues(PersonnelSoignant.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PersonnelSoignant]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<PersonnelSoignant>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<PersonnelSoignantUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<PersonnelSoignantTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PersonnelSoignantTable>? orderBy,
    _i1.OrderByListBuilder<PersonnelSoignantTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<PersonnelSoignant>(
      columnValues: columnValues(PersonnelSoignant.t.updateTable),
      where: where(PersonnelSoignant.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PersonnelSoignant.t),
      orderByList: orderByList?.call(PersonnelSoignant.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [PersonnelSoignant]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<PersonnelSoignant>> delete(
    _i1.DatabaseSession session,
    List<PersonnelSoignant> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<PersonnelSoignant>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [PersonnelSoignant].
  Future<PersonnelSoignant> deleteRow(
    _i1.DatabaseSession session,
    PersonnelSoignant row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PersonnelSoignant>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<PersonnelSoignant>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PersonnelSoignantTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<PersonnelSoignant>(
      where: where(PersonnelSoignant.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PersonnelSoignantTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<PersonnelSoignant>(
      where: where?.call(PersonnelSoignant.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PersonnelSoignant] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PersonnelSoignantTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PersonnelSoignant>(
      where: where(PersonnelSoignant.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class PersonnelSoignantAttachRowRepository {
  const PersonnelSoignantAttachRowRepository._();

  /// Creates a relation between the given [PersonnelSoignant] and [User]
  /// by setting the [PersonnelSoignant]'s foreign key `userId` to refer to the [User].
  Future<void> user(
    _i1.DatabaseSession session,
    PersonnelSoignant personnelSoignant,
    _i2.User user, {
    _i1.Transaction? transaction,
  }) async {
    if (personnelSoignant.id == null) {
      throw ArgumentError.notNull('personnelSoignant.id');
    }
    if (user.id == null) {
      throw ArgumentError.notNull('user.id');
    }

    var $personnelSoignant = personnelSoignant.copyWith(userId: user.id);
    await session.db.updateRow<PersonnelSoignant>(
      $personnelSoignant,
      columns: [PersonnelSoignant.t.userId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [PersonnelSoignant] and [Hopital]
  /// by setting the [PersonnelSoignant]'s foreign key `hopitalId` to refer to the [Hopital].
  Future<void> hopital(
    _i1.DatabaseSession session,
    PersonnelSoignant personnelSoignant,
    _i3.Hopital hopital, {
    _i1.Transaction? transaction,
  }) async {
    if (personnelSoignant.id == null) {
      throw ArgumentError.notNull('personnelSoignant.id');
    }
    if (hopital.id == null) {
      throw ArgumentError.notNull('hopital.id');
    }

    var $personnelSoignant = personnelSoignant.copyWith(hopitalId: hopital.id);
    await session.db.updateRow<PersonnelSoignant>(
      $personnelSoignant,
      columns: [PersonnelSoignant.t.hopitalId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [PersonnelSoignant] and [Pharmacie]
  /// by setting the [PersonnelSoignant]'s foreign key `pharmacieId` to refer to the [Pharmacie].
  Future<void> pharmacie(
    _i1.DatabaseSession session,
    PersonnelSoignant personnelSoignant,
    _i4.Pharmacie pharmacie, {
    _i1.Transaction? transaction,
  }) async {
    if (personnelSoignant.id == null) {
      throw ArgumentError.notNull('personnelSoignant.id');
    }
    if (pharmacie.id == null) {
      throw ArgumentError.notNull('pharmacie.id');
    }

    var $personnelSoignant = personnelSoignant.copyWith(
      pharmacieId: pharmacie.id,
    );
    await session.db.updateRow<PersonnelSoignant>(
      $personnelSoignant,
      columns: [PersonnelSoignant.t.pharmacieId],
      transaction: transaction,
    );
  }
}

class PersonnelSoignantDetachRowRepository {
  const PersonnelSoignantDetachRowRepository._();

  /// Detaches the relation between this [PersonnelSoignant] and the [Hopital] set in `hopital`
  /// by setting the [PersonnelSoignant]'s foreign key `hopitalId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> hopital(
    _i1.DatabaseSession session,
    PersonnelSoignant personnelSoignant, {
    _i1.Transaction? transaction,
  }) async {
    if (personnelSoignant.id == null) {
      throw ArgumentError.notNull('personnelSoignant.id');
    }

    var $personnelSoignant = personnelSoignant.copyWith(hopitalId: null);
    await session.db.updateRow<PersonnelSoignant>(
      $personnelSoignant,
      columns: [PersonnelSoignant.t.hopitalId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [PersonnelSoignant] and the [Pharmacie] set in `pharmacie`
  /// by setting the [PersonnelSoignant]'s foreign key `pharmacieId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> pharmacie(
    _i1.DatabaseSession session,
    PersonnelSoignant personnelSoignant, {
    _i1.Transaction? transaction,
  }) async {
    if (personnelSoignant.id == null) {
      throw ArgumentError.notNull('personnelSoignant.id');
    }

    var $personnelSoignant = personnelSoignant.copyWith(pharmacieId: null);
    await session.db.updateRow<PersonnelSoignant>(
      $personnelSoignant,
      columns: [PersonnelSoignant.t.pharmacieId],
      transaction: transaction,
    );
  }
}
