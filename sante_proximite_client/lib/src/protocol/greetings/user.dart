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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i2;
import 'package:sante_proximite_client/src/protocol/protocol.dart' as _i3;

abstract class User implements _i1.SerializableModel {
  User._({
    this.id,
    required this.nomUtilisateur,
    required this.prenomUtilisateur,
    this.telephone,
    required this.authUserId,
    this.authUser,
  });

  factory User({
    int? id,
    required String nomUtilisateur,
    required String prenomUtilisateur,
    String? telephone,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
  }) = _UserImpl;

  factory User.fromJson(Map<String, dynamic> jsonSerialization) {
    return User(
      id: jsonSerialization['id'] as int?,
      nomUtilisateur: jsonSerialization['nomUtilisateur'] as String,
      prenomUtilisateur: jsonSerialization['prenomUtilisateur'] as String,
      telephone: jsonSerialization['telephone'] as String?,
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['authUser'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String nomUtilisateur;

  String prenomUtilisateur;

  String? telephone;

  _i1.UuidValue authUserId;

  _i2.AuthUser? authUser;

  /// Returns a shallow copy of this [User]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  User copyWith({
    int? id,
    String? nomUtilisateur,
    String? prenomUtilisateur,
    String? telephone,
    _i1.UuidValue? authUserId,
    _i2.AuthUser? authUser,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'User',
      if (id != null) 'id': id,
      'nomUtilisateur': nomUtilisateur,
      'prenomUtilisateur': prenomUtilisateur,
      if (telephone != null) 'telephone': telephone,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserImpl extends User {
  _UserImpl({
    int? id,
    required String nomUtilisateur,
    required String prenomUtilisateur,
    String? telephone,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
  }) : super._(
         id: id,
         nomUtilisateur: nomUtilisateur,
         prenomUtilisateur: prenomUtilisateur,
         telephone: telephone,
         authUserId: authUserId,
         authUser: authUser,
       );

  /// Returns a shallow copy of this [User]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  User copyWith({
    Object? id = _Undefined,
    String? nomUtilisateur,
    String? prenomUtilisateur,
    Object? telephone = _Undefined,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
  }) {
    return User(
      id: id is int? ? id : this.id,
      nomUtilisateur: nomUtilisateur ?? this.nomUtilisateur,
      prenomUtilisateur: prenomUtilisateur ?? this.prenomUtilisateur,
      telephone: telephone is String? ? telephone : this.telephone,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i2.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
    );
  }
}
