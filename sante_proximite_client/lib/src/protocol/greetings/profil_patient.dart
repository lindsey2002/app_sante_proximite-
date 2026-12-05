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

import 'package:serverpod_client/serverpod_client.dart' as _i1;
import '../greetings/user.dart' as _i2;
import 'package:sante_proximite_client/src/protocol/protocol.dart' as _i3;

abstract class ProfilPatient implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
