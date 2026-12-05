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
import '../greetings/profil_patient.dart' as _i2;
import '../greetings/pharmacie.dart' as _i3;
import 'package:sante_proximite_client/src/protocol/protocol.dart' as _i4;

abstract class Ordonnance implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
