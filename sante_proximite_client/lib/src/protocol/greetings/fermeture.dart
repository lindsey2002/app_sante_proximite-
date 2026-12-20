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
import '../greetings/hopital.dart' as _i3;
import '../greetings/pharmacie.dart' as _i4;
import 'package:sante_proximite_client/src/protocol/protocol.dart' as _i5;

abstract class Fermeture extends _i1.Evenement
    implements _i2.SerializableModel {
  Fermeture._({
    this.id,
    required super.titre,
    required super.description,
    required super.dateDebut,
    required super.dateFin,
    required super.typeEvenement,
    required this.motif,
    this.hopitalId,
    this.hopital,
    this.pharmacieId,
    this.pharmacie,
  });

  factory Fermeture({
    int? id,
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String typeEvenement,
    required String motif,
    int? hopitalId,
    _i3.Hopital? hopital,
    int? pharmacieId,
    _i4.Pharmacie? pharmacie,
  }) = _FermetureImpl;

  factory Fermeture.fromJson(Map<String, dynamic> jsonSerialization) {
    return Fermeture(
      id: jsonSerialization['id'] as int?,
      titre: jsonSerialization['titre'] as String,
      description: jsonSerialization['description'] as String,
      dateDebut: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateDebut'],
      ),
      dateFin: _i2.DateTimeJsonExtension.fromJson(jsonSerialization['dateFin']),
      typeEvenement: jsonSerialization['typeEvenement'] as String,
      motif: jsonSerialization['motif'] as String,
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

  String motif;

  int? hopitalId;

  _i3.Hopital? hopital;

  int? pharmacieId;

  _i4.Pharmacie? pharmacie;

  /// Returns a shallow copy of this [Fermeture]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  Fermeture copyWith({
    int? id,
    String? titre,
    String? description,
    DateTime? dateDebut,
    DateTime? dateFin,
    String? typeEvenement,
    String? motif,
    int? hopitalId,
    _i3.Hopital? hopital,
    int? pharmacieId,
    _i4.Pharmacie? pharmacie,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Fermeture',
      if (id != null) 'id': id,
      'titre': titre,
      'description': description,
      'dateDebut': dateDebut.toJson(),
      'dateFin': dateFin.toJson(),
      'typeEvenement': typeEvenement,
      'motif': motif,
      if (hopitalId != null) 'hopitalId': hopitalId,
      if (hopital != null) 'hopital': hopital?.toJson(),
      if (pharmacieId != null) 'pharmacieId': pharmacieId,
      if (pharmacie != null) 'pharmacie': pharmacie?.toJson(),
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FermetureImpl extends Fermeture {
  _FermetureImpl({
    int? id,
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String typeEvenement,
    required String motif,
    int? hopitalId,
    _i3.Hopital? hopital,
    int? pharmacieId,
    _i4.Pharmacie? pharmacie,
  }) : super._(
         id: id,
         titre: titre,
         description: description,
         dateDebut: dateDebut,
         dateFin: dateFin,
         typeEvenement: typeEvenement,
         motif: motif,
         hopitalId: hopitalId,
         hopital: hopital,
         pharmacieId: pharmacieId,
         pharmacie: pharmacie,
       );

  /// Returns a shallow copy of this [Fermeture]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  Fermeture copyWith({
    Object? id = _Undefined,
    String? titre,
    String? description,
    DateTime? dateDebut,
    DateTime? dateFin,
    String? typeEvenement,
    String? motif,
    Object? hopitalId = _Undefined,
    Object? hopital = _Undefined,
    Object? pharmacieId = _Undefined,
    Object? pharmacie = _Undefined,
  }) {
    return Fermeture(
      id: id is int? ? id : this.id,
      titre: titre ?? this.titre,
      description: description ?? this.description,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      typeEvenement: typeEvenement ?? this.typeEvenement,
      motif: motif ?? this.motif,
      hopitalId: hopitalId is int? ? hopitalId : this.hopitalId,
      hopital: hopital is _i3.Hopital? ? hopital : this.hopital?.copyWith(),
      pharmacieId: pharmacieId is int? ? pharmacieId : this.pharmacieId,
      pharmacie: pharmacie is _i4.Pharmacie?
          ? pharmacie
          : this.pharmacie?.copyWith(),
    );
  }
}
