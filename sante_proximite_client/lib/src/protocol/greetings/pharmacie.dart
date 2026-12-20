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
import 'package:serverpod_client/serverpod_client.dart' as _i2;

abstract class Pharmacie extends _i1.StructureDeSante
    implements _i2.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  bool pharmacieDeGarde;

  bool statutOuverture;

  String numeroLicence;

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
