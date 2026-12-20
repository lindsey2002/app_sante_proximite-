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

import 'package:serverpod/serverpod.dart' as _i1;

class StructureDeSante
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  StructureDeSante({
    required this.nomEtablissement,
    required this.adresse,
    required this.latitude,
    required this.longitude,
    this.telephone,
    required this.email,
    bool? estActif,
    String? statutValidation,
  }) : estActif = estActif ?? true,
       statutValidation = statutValidation ?? 'EN_ATTENTE';

  factory StructureDeSante.fromJson(Map<String, dynamic> jsonSerialization) {
    return StructureDeSante(
      nomEtablissement: jsonSerialization['nomEtablissement'] as String,
      adresse: jsonSerialization['adresse'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      telephone: jsonSerialization['telephone'] as String?,
      email: jsonSerialization['email'] as String,
      estActif: jsonSerialization['estActif'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['estActif']),
      statutValidation: jsonSerialization['statutValidation'] as String?,
    );
  }

  String nomEtablissement;

  String adresse;

  double latitude;

  double longitude;

  String? telephone;

  String email;

  bool estActif;

  String statutValidation;

  /// Returns a shallow copy of this [StructureDeSante]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StructureDeSante copyWith({
    String? nomEtablissement,
    String? adresse,
    double? latitude,
    double? longitude,
    Object? telephone = _Undefined,
    String? email,
    bool? estActif,
    String? statutValidation,
  }) {
    return StructureDeSante(
      nomEtablissement: nomEtablissement ?? this.nomEtablissement,
      adresse: adresse ?? this.adresse,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      telephone: telephone is String? ? telephone : this.telephone,
      email: email ?? this.email,
      estActif: estActif ?? this.estActif,
      statutValidation: statutValidation ?? this.statutValidation,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StructureDeSante',
      'nomEtablissement': nomEtablissement,
      'adresse': adresse,
      'latitude': latitude,
      'longitude': longitude,
      if (telephone != null) 'telephone': telephone,
      'email': email,
      'estActif': estActif,
      'statutValidation': statutValidation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StructureDeSante',
      'nomEtablissement': nomEtablissement,
      'adresse': adresse,
      'latitude': latitude,
      'longitude': longitude,
      if (telephone != null) 'telephone': telephone,
      'email': email,
      'estActif': estActif,
      'statutValidation': statutValidation,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}
