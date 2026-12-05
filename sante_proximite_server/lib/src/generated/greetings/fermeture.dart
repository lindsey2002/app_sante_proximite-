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
import 'package:serverpod/serverpod.dart' as _i2;

abstract class Fermeture extends _i1.Evenement
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  Fermeture._({
    required super.titre,
    required super.description,
    required super.dateDebut,
    required super.dateFin,
    required super.typeEvenement,
    required this.motif,
  });

  factory Fermeture({
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String typeEvenement,
    required String motif,
  }) = _FermetureImpl;

  factory Fermeture.fromJson(Map<String, dynamic> jsonSerialization) {
    return Fermeture(
      titre: jsonSerialization['titre'] as String,
      description: jsonSerialization['description'] as String,
      dateDebut: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateDebut'],
      ),
      dateFin: _i2.DateTimeJsonExtension.fromJson(jsonSerialization['dateFin']),
      typeEvenement: jsonSerialization['typeEvenement'] as String,
      motif: jsonSerialization['motif'] as String,
    );
  }

  String motif;

  /// Returns a shallow copy of this [Fermeture]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  Fermeture copyWith({
    String? titre,
    String? description,
    DateTime? dateDebut,
    DateTime? dateFin,
    String? typeEvenement,
    String? motif,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Fermeture',
      'titre': titre,
      'description': description,
      'dateDebut': dateDebut.toJson(),
      'dateFin': dateFin.toJson(),
      'typeEvenement': typeEvenement,
      'motif': motif,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Fermeture',
      'titre': titre,
      'description': description,
      'dateDebut': dateDebut.toJson(),
      'dateFin': dateFin.toJson(),
      'typeEvenement': typeEvenement,
      'motif': motif,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _FermetureImpl extends Fermeture {
  _FermetureImpl({
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String typeEvenement,
    required String motif,
  }) : super._(
         titre: titre,
         description: description,
         dateDebut: dateDebut,
         dateFin: dateFin,
         typeEvenement: typeEvenement,
         motif: motif,
       );

  /// Returns a shallow copy of this [Fermeture]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  Fermeture copyWith({
    String? titre,
    String? description,
    DateTime? dateDebut,
    DateTime? dateFin,
    String? typeEvenement,
    String? motif,
  }) {
    return Fermeture(
      titre: titre ?? this.titre,
      description: description ?? this.description,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      typeEvenement: typeEvenement ?? this.typeEvenement,
      motif: motif ?? this.motif,
    );
  }
}
