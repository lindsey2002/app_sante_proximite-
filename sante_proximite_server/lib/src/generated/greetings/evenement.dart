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

class Evenement implements _i1.SerializableModel, _i1.ProtocolSerialization {
  Evenement({
    required this.titre,
    required this.description,
    required this.dateDebut,
    required this.dateFin,
    required this.typeEvenement,
  });

  factory Evenement.fromJson(Map<String, dynamic> jsonSerialization) {
    return Evenement(
      titre: jsonSerialization['titre'] as String,
      description: jsonSerialization['description'] as String,
      dateDebut: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['dateDebut'],
      ),
      dateFin: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['dateFin']),
      typeEvenement: jsonSerialization['typeEvenement'] as String,
    );
  }

  String titre;

  String description;

  DateTime dateDebut;

  DateTime dateFin;

  String typeEvenement;

  /// Returns a shallow copy of this [Evenement]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Evenement copyWith({
    String? titre,
    String? description,
    DateTime? dateDebut,
    DateTime? dateFin,
    String? typeEvenement,
  }) {
    return Evenement(
      titre: titre ?? this.titre,
      description: description ?? this.description,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      typeEvenement: typeEvenement ?? this.typeEvenement,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Evenement',
      'titre': titre,
      'description': description,
      'dateDebut': dateDebut.toJson(),
      'dateFin': dateFin.toJson(),
      'typeEvenement': typeEvenement,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Evenement',
      'titre': titre,
      'description': description,
      'dateDebut': dateDebut.toJson(),
      'dateFin': dateFin.toJson(),
      'typeEvenement': typeEvenement,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}
