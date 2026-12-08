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
import '../greetings/hopital.dart' as _i3;
import '../greetings/pharmacie.dart' as _i4;
import 'package:sante_proximite_client/src/protocol/protocol.dart' as _i5;

abstract class PersonnelSoignant implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
