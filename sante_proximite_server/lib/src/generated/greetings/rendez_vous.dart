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
import '../greetings/profil_patient.dart' as _i3;
import '../greetings/hopital.dart' as _i4;
import '../greetings/personnel_soignant.dart' as _i5;
import 'package:sante_proximite_server/src/generated/protocol.dart' as _i6;

abstract class RendezVous extends _i1.Evenement
    implements _i2.TableRow<int?>, _i2.ProtocolSerialization {
  RendezVous._({
    this.id,
    required super.titre,
    required super.description,
    required super.dateDebut,
    required super.dateFin,
    required super.typeEvenement,
    required this.dateHeure,
    required this.status,
    this.motif,
    this.commentaire,
    required this.profilPatientId,
    this.profilPatient,
    this.hopitalId,
    this.hopital,
    this.personnelSoignantId,
    this.personnelSoignant,
  });

  factory RendezVous({
    int? id,
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String typeEvenement,
    required DateTime dateHeure,
    required String status,
    String? motif,
    String? commentaire,
    required int profilPatientId,
    _i3.ProfilPatient? profilPatient,
    int? hopitalId,
    _i4.Hopital? hopital,
    int? personnelSoignantId,
    _i5.PersonnelSoignant? personnelSoignant,
  }) = _RendezVousImpl;

  factory RendezVous.fromJson(Map<String, dynamic> jsonSerialization) {
    return RendezVous(
      id: jsonSerialization['id'] as int?,
      titre: jsonSerialization['titre'] as String,
      description: jsonSerialization['description'] as String,
      dateDebut: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateDebut'],
      ),
      dateFin: _i2.DateTimeJsonExtension.fromJson(jsonSerialization['dateFin']),
      typeEvenement: jsonSerialization['typeEvenement'] as String,
      dateHeure: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateHeure'],
      ),
      status: jsonSerialization['status'] as String,
      motif: jsonSerialization['motif'] as String?,
      commentaire: jsonSerialization['commentaire'] as String?,
      profilPatientId: jsonSerialization['profilPatientId'] as int,
      profilPatient: jsonSerialization['profilPatient'] == null
          ? null
          : _i6.Protocol().deserialize<_i3.ProfilPatient>(
              jsonSerialization['profilPatient'],
            ),
      hopitalId: jsonSerialization['hopitalId'] as int?,
      hopital: jsonSerialization['hopital'] == null
          ? null
          : _i6.Protocol().deserialize<_i4.Hopital>(
              jsonSerialization['hopital'],
            ),
      personnelSoignantId: jsonSerialization['personnelSoignantId'] as int?,
      personnelSoignant: jsonSerialization['personnelSoignant'] == null
          ? null
          : _i6.Protocol().deserialize<_i5.PersonnelSoignant>(
              jsonSerialization['personnelSoignant'],
            ),
    );
  }

  static final t = RendezVousTable();

  static const db = RendezVousRepository._();

  @override
  int? id;

  DateTime dateHeure;

  String status;

  String? motif;

  String? commentaire;

  int profilPatientId;

  _i3.ProfilPatient? profilPatient;

  int? hopitalId;

  _i4.Hopital? hopital;

  int? personnelSoignantId;

  _i5.PersonnelSoignant? personnelSoignant;

  @override
  _i2.Table<int?> get table => t;

  /// Returns a shallow copy of this [RendezVous]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  RendezVous copyWith({
    int? id,
    String? titre,
    String? description,
    DateTime? dateDebut,
    DateTime? dateFin,
    String? typeEvenement,
    DateTime? dateHeure,
    String? status,
    String? motif,
    String? commentaire,
    int? profilPatientId,
    _i3.ProfilPatient? profilPatient,
    int? hopitalId,
    _i4.Hopital? hopital,
    int? personnelSoignantId,
    _i5.PersonnelSoignant? personnelSoignant,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RendezVous',
      if (id != null) 'id': id,
      'titre': titre,
      'description': description,
      'dateDebut': dateDebut.toJson(),
      'dateFin': dateFin.toJson(),
      'typeEvenement': typeEvenement,
      'dateHeure': dateHeure.toJson(),
      'status': status,
      if (motif != null) 'motif': motif,
      if (commentaire != null) 'commentaire': commentaire,
      'profilPatientId': profilPatientId,
      if (profilPatient != null) 'profilPatient': profilPatient?.toJson(),
      if (hopitalId != null) 'hopitalId': hopitalId,
      if (hopital != null) 'hopital': hopital?.toJson(),
      if (personnelSoignantId != null)
        'personnelSoignantId': personnelSoignantId,
      if (personnelSoignant != null)
        'personnelSoignant': personnelSoignant?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RendezVous',
      if (id != null) 'id': id,
      'titre': titre,
      'description': description,
      'dateDebut': dateDebut.toJson(),
      'dateFin': dateFin.toJson(),
      'typeEvenement': typeEvenement,
      'dateHeure': dateHeure.toJson(),
      'status': status,
      if (motif != null) 'motif': motif,
      if (commentaire != null) 'commentaire': commentaire,
      'profilPatientId': profilPatientId,
      if (profilPatient != null)
        'profilPatient': profilPatient?.toJsonForProtocol(),
      if (hopitalId != null) 'hopitalId': hopitalId,
      if (hopital != null) 'hopital': hopital?.toJsonForProtocol(),
      if (personnelSoignantId != null)
        'personnelSoignantId': personnelSoignantId,
      if (personnelSoignant != null)
        'personnelSoignant': personnelSoignant?.toJsonForProtocol(),
    };
  }

  static RendezVousInclude include({
    _i3.ProfilPatientInclude? profilPatient,
    _i4.HopitalInclude? hopital,
    _i5.PersonnelSoignantInclude? personnelSoignant,
  }) {
    return RendezVousInclude._(
      profilPatient: profilPatient,
      hopital: hopital,
      personnelSoignant: personnelSoignant,
    );
  }

  static RendezVousIncludeList includeList({
    _i2.WhereExpressionBuilder<RendezVousTable>? where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<RendezVousTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<RendezVousTable>? orderByList,
    RendezVousInclude? include,
  }) {
    return RendezVousIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RendezVous.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RendezVous.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RendezVousImpl extends RendezVous {
  _RendezVousImpl({
    int? id,
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String typeEvenement,
    required DateTime dateHeure,
    required String status,
    String? motif,
    String? commentaire,
    required int profilPatientId,
    _i3.ProfilPatient? profilPatient,
    int? hopitalId,
    _i4.Hopital? hopital,
    int? personnelSoignantId,
    _i5.PersonnelSoignant? personnelSoignant,
  }) : super._(
         id: id,
         titre: titre,
         description: description,
         dateDebut: dateDebut,
         dateFin: dateFin,
         typeEvenement: typeEvenement,
         dateHeure: dateHeure,
         status: status,
         motif: motif,
         commentaire: commentaire,
         profilPatientId: profilPatientId,
         profilPatient: profilPatient,
         hopitalId: hopitalId,
         hopital: hopital,
         personnelSoignantId: personnelSoignantId,
         personnelSoignant: personnelSoignant,
       );

  /// Returns a shallow copy of this [RendezVous]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  RendezVous copyWith({
    Object? id = _Undefined,
    String? titre,
    String? description,
    DateTime? dateDebut,
    DateTime? dateFin,
    String? typeEvenement,
    DateTime? dateHeure,
    String? status,
    Object? motif = _Undefined,
    Object? commentaire = _Undefined,
    int? profilPatientId,
    Object? profilPatient = _Undefined,
    Object? hopitalId = _Undefined,
    Object? hopital = _Undefined,
    Object? personnelSoignantId = _Undefined,
    Object? personnelSoignant = _Undefined,
  }) {
    return RendezVous(
      id: id is int? ? id : this.id,
      titre: titre ?? this.titre,
      description: description ?? this.description,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      typeEvenement: typeEvenement ?? this.typeEvenement,
      dateHeure: dateHeure ?? this.dateHeure,
      status: status ?? this.status,
      motif: motif is String? ? motif : this.motif,
      commentaire: commentaire is String? ? commentaire : this.commentaire,
      profilPatientId: profilPatientId ?? this.profilPatientId,
      profilPatient: profilPatient is _i3.ProfilPatient?
          ? profilPatient
          : this.profilPatient?.copyWith(),
      hopitalId: hopitalId is int? ? hopitalId : this.hopitalId,
      hopital: hopital is _i4.Hopital? ? hopital : this.hopital?.copyWith(),
      personnelSoignantId: personnelSoignantId is int?
          ? personnelSoignantId
          : this.personnelSoignantId,
      personnelSoignant: personnelSoignant is _i5.PersonnelSoignant?
          ? personnelSoignant
          : this.personnelSoignant?.copyWith(),
    );
  }
}

class RendezVousUpdateTable extends _i2.UpdateTable<RendezVousTable> {
  RendezVousUpdateTable(super.table);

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

  _i2.ColumnValue<DateTime, DateTime> dateHeure(DateTime value) =>
      _i2.ColumnValue(
        table.dateHeure,
        value,
      );

  _i2.ColumnValue<String, String> status(String value) => _i2.ColumnValue(
    table.status,
    value,
  );

  _i2.ColumnValue<String, String> motif(String? value) => _i2.ColumnValue(
    table.motif,
    value,
  );

  _i2.ColumnValue<String, String> commentaire(String? value) => _i2.ColumnValue(
    table.commentaire,
    value,
  );

  _i2.ColumnValue<int, int> profilPatientId(int value) => _i2.ColumnValue(
    table.profilPatientId,
    value,
  );

  _i2.ColumnValue<int, int> hopitalId(int? value) => _i2.ColumnValue(
    table.hopitalId,
    value,
  );

  _i2.ColumnValue<int, int> personnelSoignantId(int? value) => _i2.ColumnValue(
    table.personnelSoignantId,
    value,
  );
}

class RendezVousTable extends _i2.Table<int?> {
  RendezVousTable({super.tableRelation}) : super(tableName: 'rendez_vous') {
    updateTable = RendezVousUpdateTable(this);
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
    dateHeure = _i2.ColumnDateTime(
      'dateHeure',
      this,
    );
    status = _i2.ColumnString(
      'status',
      this,
    );
    motif = _i2.ColumnString(
      'motif',
      this,
    );
    commentaire = _i2.ColumnString(
      'commentaire',
      this,
    );
    profilPatientId = _i2.ColumnInt(
      'profilPatientId',
      this,
    );
    hopitalId = _i2.ColumnInt(
      'hopitalId',
      this,
    );
    personnelSoignantId = _i2.ColumnInt(
      'personnelSoignantId',
      this,
    );
  }

  late final RendezVousUpdateTable updateTable;

  late final _i2.ColumnString titre;

  late final _i2.ColumnString description;

  late final _i2.ColumnDateTime dateDebut;

  late final _i2.ColumnDateTime dateFin;

  late final _i2.ColumnString typeEvenement;

  late final _i2.ColumnDateTime dateHeure;

  late final _i2.ColumnString status;

  late final _i2.ColumnString motif;

  late final _i2.ColumnString commentaire;

  late final _i2.ColumnInt profilPatientId;

  _i3.ProfilPatientTable? _profilPatient;

  late final _i2.ColumnInt hopitalId;

  _i4.HopitalTable? _hopital;

  late final _i2.ColumnInt personnelSoignantId;

  _i5.PersonnelSoignantTable? _personnelSoignant;

  _i3.ProfilPatientTable get profilPatient {
    if (_profilPatient != null) return _profilPatient!;
    _profilPatient = _i2.createRelationTable(
      relationFieldName: 'profilPatient',
      field: RendezVous.t.profilPatientId,
      foreignField: _i3.ProfilPatient.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.ProfilPatientTable(tableRelation: foreignTableRelation),
    );
    return _profilPatient!;
  }

  _i4.HopitalTable get hopital {
    if (_hopital != null) return _hopital!;
    _hopital = _i2.createRelationTable(
      relationFieldName: 'hopital',
      field: RendezVous.t.hopitalId,
      foreignField: _i4.Hopital.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i4.HopitalTable(tableRelation: foreignTableRelation),
    );
    return _hopital!;
  }

  _i5.PersonnelSoignantTable get personnelSoignant {
    if (_personnelSoignant != null) return _personnelSoignant!;
    _personnelSoignant = _i2.createRelationTable(
      relationFieldName: 'personnelSoignant',
      field: RendezVous.t.personnelSoignantId,
      foreignField: _i5.PersonnelSoignant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i5.PersonnelSoignantTable(tableRelation: foreignTableRelation),
    );
    return _personnelSoignant!;
  }

  @override
  List<_i2.Column> get columns => [
    id,
    titre,
    description,
    dateDebut,
    dateFin,
    typeEvenement,
    dateHeure,
    status,
    motif,
    commentaire,
    profilPatientId,
    hopitalId,
    personnelSoignantId,
  ];

  @override
  _i2.Table? getRelationTable(String relationField) {
    if (relationField == 'profilPatient') {
      return profilPatient;
    }
    if (relationField == 'hopital') {
      return hopital;
    }
    if (relationField == 'personnelSoignant') {
      return personnelSoignant;
    }
    return null;
  }
}

class RendezVousInclude extends _i2.IncludeObject {
  RendezVousInclude._({
    _i3.ProfilPatientInclude? profilPatient,
    _i4.HopitalInclude? hopital,
    _i5.PersonnelSoignantInclude? personnelSoignant,
  }) {
    _profilPatient = profilPatient;
    _hopital = hopital;
    _personnelSoignant = personnelSoignant;
  }

  _i3.ProfilPatientInclude? _profilPatient;

  _i4.HopitalInclude? _hopital;

  _i5.PersonnelSoignantInclude? _personnelSoignant;

  @override
  Map<String, _i2.Include?> get includes => {
    'profilPatient': _profilPatient,
    'hopital': _hopital,
    'personnelSoignant': _personnelSoignant,
  };

  @override
  _i2.Table<int?> get table => RendezVous.t;
}

class RendezVousIncludeList extends _i2.IncludeList {
  RendezVousIncludeList._({
    _i2.WhereExpressionBuilder<RendezVousTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RendezVous.t);
  }

  @override
  Map<String, _i2.Include?> get includes => include?.includes ?? {};

  @override
  _i2.Table<int?> get table => RendezVous.t;
}

class RendezVousRepository {
  const RendezVousRepository._();

  final attachRow = const RendezVousAttachRowRepository._();

  final detachRow = const RendezVousDetachRowRepository._();

  /// Returns a list of [RendezVous]s matching the given query parameters.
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
  Future<List<RendezVous>> find(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<RendezVousTable>? where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<RendezVousTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<RendezVousTable>? orderByList,
    _i2.Transaction? transaction,
    RendezVousInclude? include,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RendezVous>(
      where: where?.call(RendezVous.t),
      orderBy: orderBy?.call(RendezVous.t),
      orderByList: orderByList?.call(RendezVous.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [RendezVous] matching the given query parameters.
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
  Future<RendezVous?> findFirstRow(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<RendezVousTable>? where,
    int? offset,
    _i2.OrderByBuilder<RendezVousTable>? orderBy,
    bool orderDescending = false,
    _i2.OrderByListBuilder<RendezVousTable>? orderByList,
    _i2.Transaction? transaction,
    RendezVousInclude? include,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RendezVous>(
      where: where?.call(RendezVous.t),
      orderBy: orderBy?.call(RendezVous.t),
      orderByList: orderByList?.call(RendezVous.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RendezVous] by its [id] or null if no such row exists.
  Future<RendezVous?> findById(
    _i2.DatabaseSession session,
    int id, {
    _i2.Transaction? transaction,
    RendezVousInclude? include,
    _i2.LockMode? lockMode,
    _i2.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RendezVous>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RendezVous]s in the list and returns the inserted rows.
  ///
  /// The returned [RendezVous]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<RendezVous>> insert(
    _i2.DatabaseSession session,
    List<RendezVous> rows, {
    _i2.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<RendezVous>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [RendezVous] and returns the inserted row.
  ///
  /// The returned [RendezVous] will have its `id` field set.
  Future<RendezVous> insertRow(
    _i2.DatabaseSession session,
    RendezVous row, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.insertRow<RendezVous>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RendezVous]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RendezVous>> update(
    _i2.DatabaseSession session,
    List<RendezVous> rows, {
    _i2.ColumnSelections<RendezVousTable>? columns,
    _i2.Transaction? transaction,
  }) async {
    return session.db.update<RendezVous>(
      rows,
      columns: columns?.call(RendezVous.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RendezVous]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RendezVous> updateRow(
    _i2.DatabaseSession session,
    RendezVous row, {
    _i2.ColumnSelections<RendezVousTable>? columns,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateRow<RendezVous>(
      row,
      columns: columns?.call(RendezVous.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RendezVous] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RendezVous?> updateById(
    _i2.DatabaseSession session,
    int id, {
    required _i2.ColumnValueListBuilder<RendezVousUpdateTable> columnValues,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateById<RendezVous>(
      id,
      columnValues: columnValues(RendezVous.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RendezVous]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RendezVous>> updateWhere(
    _i2.DatabaseSession session, {
    required _i2.ColumnValueListBuilder<RendezVousUpdateTable> columnValues,
    required _i2.WhereExpressionBuilder<RendezVousTable> where,
    int? limit,
    int? offset,
    _i2.OrderByBuilder<RendezVousTable>? orderBy,
    _i2.OrderByListBuilder<RendezVousTable>? orderByList,
    bool orderDescending = false,
    _i2.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RendezVous>(
      columnValues: columnValues(RendezVous.t.updateTable),
      where: where(RendezVous.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RendezVous.t),
      orderByList: orderByList?.call(RendezVous.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RendezVous]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RendezVous>> delete(
    _i2.DatabaseSession session,
    List<RendezVous> rows, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.delete<RendezVous>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RendezVous].
  Future<RendezVous> deleteRow(
    _i2.DatabaseSession session,
    RendezVous row, {
    _i2.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RendezVous>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RendezVous>> deleteWhere(
    _i2.DatabaseSession session, {
    required _i2.WhereExpressionBuilder<RendezVousTable> where,
    _i2.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RendezVous>(
      where: where(RendezVous.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i2.DatabaseSession session, {
    _i2.WhereExpressionBuilder<RendezVousTable>? where,
    int? limit,
    _i2.Transaction? transaction,
  }) async {
    return session.db.count<RendezVous>(
      where: where?.call(RendezVous.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RendezVous] rows matching the [where] expression.
  Future<void> lockRows(
    _i2.DatabaseSession session, {
    required _i2.WhereExpressionBuilder<RendezVousTable> where,
    required _i2.LockMode lockMode,
    required _i2.Transaction transaction,
    _i2.LockBehavior lockBehavior = _i2.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RendezVous>(
      where: where(RendezVous.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RendezVousAttachRowRepository {
  const RendezVousAttachRowRepository._();

  /// Creates a relation between the given [RendezVous] and [ProfilPatient]
  /// by setting the [RendezVous]'s foreign key `profilPatientId` to refer to the [ProfilPatient].
  Future<void> profilPatient(
    _i2.DatabaseSession session,
    RendezVous rendezVous,
    _i3.ProfilPatient profilPatient, {
    _i2.Transaction? transaction,
  }) async {
    if (rendezVous.id == null) {
      throw ArgumentError.notNull('rendezVous.id');
    }
    if (profilPatient.id == null) {
      throw ArgumentError.notNull('profilPatient.id');
    }

    var $rendezVous = rendezVous.copyWith(profilPatientId: profilPatient.id);
    await session.db.updateRow<RendezVous>(
      $rendezVous,
      columns: [RendezVous.t.profilPatientId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RendezVous] and [Hopital]
  /// by setting the [RendezVous]'s foreign key `hopitalId` to refer to the [Hopital].
  Future<void> hopital(
    _i2.DatabaseSession session,
    RendezVous rendezVous,
    _i4.Hopital hopital, {
    _i2.Transaction? transaction,
  }) async {
    if (rendezVous.id == null) {
      throw ArgumentError.notNull('rendezVous.id');
    }
    if (hopital.id == null) {
      throw ArgumentError.notNull('hopital.id');
    }

    var $rendezVous = rendezVous.copyWith(hopitalId: hopital.id);
    await session.db.updateRow<RendezVous>(
      $rendezVous,
      columns: [RendezVous.t.hopitalId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RendezVous] and [PersonnelSoignant]
  /// by setting the [RendezVous]'s foreign key `personnelSoignantId` to refer to the [PersonnelSoignant].
  Future<void> personnelSoignant(
    _i2.DatabaseSession session,
    RendezVous rendezVous,
    _i5.PersonnelSoignant personnelSoignant, {
    _i2.Transaction? transaction,
  }) async {
    if (rendezVous.id == null) {
      throw ArgumentError.notNull('rendezVous.id');
    }
    if (personnelSoignant.id == null) {
      throw ArgumentError.notNull('personnelSoignant.id');
    }

    var $rendezVous = rendezVous.copyWith(
      personnelSoignantId: personnelSoignant.id,
    );
    await session.db.updateRow<RendezVous>(
      $rendezVous,
      columns: [RendezVous.t.personnelSoignantId],
      transaction: transaction,
    );
  }
}

class RendezVousDetachRowRepository {
  const RendezVousDetachRowRepository._();

  /// Detaches the relation between this [RendezVous] and the [Hopital] set in `hopital`
  /// by setting the [RendezVous]'s foreign key `hopitalId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> hopital(
    _i2.DatabaseSession session,
    RendezVous rendezVous, {
    _i2.Transaction? transaction,
  }) async {
    if (rendezVous.id == null) {
      throw ArgumentError.notNull('rendezVous.id');
    }

    var $rendezVous = rendezVous.copyWith(hopitalId: null);
    await session.db.updateRow<RendezVous>(
      $rendezVous,
      columns: [RendezVous.t.hopitalId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [RendezVous] and the [PersonnelSoignant] set in `personnelSoignant`
  /// by setting the [RendezVous]'s foreign key `personnelSoignantId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> personnelSoignant(
    _i2.DatabaseSession session,
    RendezVous rendezVous, {
    _i2.Transaction? transaction,
  }) async {
    if (rendezVous.id == null) {
      throw ArgumentError.notNull('rendezVous.id');
    }

    var $rendezVous = rendezVous.copyWith(personnelSoignantId: null);
    await session.db.updateRow<RendezVous>(
      $rendezVous,
      columns: [RendezVous.t.personnelSoignantId],
      transaction: transaction,
    );
  }
}
