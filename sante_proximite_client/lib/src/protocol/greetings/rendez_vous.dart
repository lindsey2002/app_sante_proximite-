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
import '../greetings/profil_patient.dart' as _i3;
import '../greetings/hopital.dart' as _i4;
import '../greetings/personnel_soignant.dart' as _i5;
import 'package:sante_proximite_client/src/protocol/protocol.dart' as _i6;

abstract class RendezVous extends _i1.Evenement
    implements _i2.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
