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

abstract class Hopital extends _i1.StructureDeSante
    implements _i2.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  bool urgences24h;

  int capaciteLits;

  String specialites;

  String description;

  String typeHopital;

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
