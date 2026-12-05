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
import 'package:sante_proximite_client/src/protocol/protocol.dart' as _i3;

abstract class RechercherProduit implements _i1.SerializableModel {
  RechercherProduit._({
    this.id,
    required this.termeRecherche,
    required this.dateHeure,
    required this.rayonKm,
    required this.profilPatientId,
    this.profilPatient,
  });

  factory RechercherProduit({
    int? id,
    required String termeRecherche,
    required DateTime dateHeure,
    required double rayonKm,
    required int profilPatientId,
    _i2.ProfilPatient? profilPatient,
  }) = _RechercherProduitImpl;

  factory RechercherProduit.fromJson(Map<String, dynamic> jsonSerialization) {
    return RechercherProduit(
      id: jsonSerialization['id'] as int?,
      termeRecherche: jsonSerialization['termeRecherche'] as String,
      dateHeure: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateHeure'],
      ),
      rayonKm: (jsonSerialization['rayonKm'] as num).toDouble(),
      profilPatientId: jsonSerialization['profilPatientId'] as int,
      profilPatient: jsonSerialization['profilPatient'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.ProfilPatient>(
              jsonSerialization['profilPatient'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String termeRecherche;

  DateTime dateHeure;

  double rayonKm;

  int profilPatientId;

  _i2.ProfilPatient? profilPatient;

  /// Returns a shallow copy of this [RechercherProduit]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RechercherProduit copyWith({
    int? id,
    String? termeRecherche,
    DateTime? dateHeure,
    double? rayonKm,
    int? profilPatientId,
    _i2.ProfilPatient? profilPatient,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RechercherProduit',
      if (id != null) 'id': id,
      'termeRecherche': termeRecherche,
      'dateHeure': dateHeure.toJson(),
      'rayonKm': rayonKm,
      'profilPatientId': profilPatientId,
      if (profilPatient != null) 'profilPatient': profilPatient?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RechercherProduitImpl extends RechercherProduit {
  _RechercherProduitImpl({
    int? id,
    required String termeRecherche,
    required DateTime dateHeure,
    required double rayonKm,
    required int profilPatientId,
    _i2.ProfilPatient? profilPatient,
  }) : super._(
         id: id,
         termeRecherche: termeRecherche,
         dateHeure: dateHeure,
         rayonKm: rayonKm,
         profilPatientId: profilPatientId,
         profilPatient: profilPatient,
       );

  /// Returns a shallow copy of this [RechercherProduit]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RechercherProduit copyWith({
    Object? id = _Undefined,
    String? termeRecherche,
    DateTime? dateHeure,
    double? rayonKm,
    int? profilPatientId,
    Object? profilPatient = _Undefined,
  }) {
    return RechercherProduit(
      id: id is int? ? id : this.id,
      termeRecherche: termeRecherche ?? this.termeRecherche,
      dateHeure: dateHeure ?? this.dateHeure,
      rayonKm: rayonKm ?? this.rayonKm,
      profilPatientId: profilPatientId ?? this.profilPatientId,
      profilPatient: profilPatient is _i2.ProfilPatient?
          ? profilPatient
          : this.profilPatient?.copyWith(),
    );
  }
}
