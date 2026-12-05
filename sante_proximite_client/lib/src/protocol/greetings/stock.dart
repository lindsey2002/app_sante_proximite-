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
import '../greetings/rechercher_produit.dart' as _i2;
import '../greetings/pharmacie.dart' as _i3;
import 'package:sante_proximite_client/src/protocol/protocol.dart' as _i4;

abstract class Stock implements _i1.SerializableModel {
  Stock._({
    this.id,
    required this.nomProduit,
    required this.quantite,
    required this.prix,
    required this.disponibilite,
    required this.rechercheProduitId,
    this.rechercheProduit,
    this.pharmacieId,
    this.pharmacie,
  });

  factory Stock({
    int? id,
    required String nomProduit,
    required int quantite,
    required double prix,
    required bool disponibilite,
    required int rechercheProduitId,
    _i2.RechercherProduit? rechercheProduit,
    int? pharmacieId,
    _i3.Pharmacie? pharmacie,
  }) = _StockImpl;

  factory Stock.fromJson(Map<String, dynamic> jsonSerialization) {
    return Stock(
      id: jsonSerialization['id'] as int?,
      nomProduit: jsonSerialization['nomProduit'] as String,
      quantite: jsonSerialization['quantite'] as int,
      prix: (jsonSerialization['prix'] as num).toDouble(),
      disponibilite: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['disponibilite'],
      ),
      rechercheProduitId: jsonSerialization['rechercheProduitId'] as int,
      rechercheProduit: jsonSerialization['rechercheProduit'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.RechercherProduit>(
              jsonSerialization['rechercheProduit'],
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

  String nomProduit;

  int quantite;

  double prix;

  bool disponibilite;

  int rechercheProduitId;

  _i2.RechercherProduit? rechercheProduit;

  int? pharmacieId;

  _i3.Pharmacie? pharmacie;

  /// Returns a shallow copy of this [Stock]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Stock copyWith({
    int? id,
    String? nomProduit,
    int? quantite,
    double? prix,
    bool? disponibilite,
    int? rechercheProduitId,
    _i2.RechercherProduit? rechercheProduit,
    int? pharmacieId,
    _i3.Pharmacie? pharmacie,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Stock',
      if (id != null) 'id': id,
      'nomProduit': nomProduit,
      'quantite': quantite,
      'prix': prix,
      'disponibilite': disponibilite,
      'rechercheProduitId': rechercheProduitId,
      if (rechercheProduit != null)
        'rechercheProduit': rechercheProduit?.toJson(),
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

class _StockImpl extends Stock {
  _StockImpl({
    int? id,
    required String nomProduit,
    required int quantite,
    required double prix,
    required bool disponibilite,
    required int rechercheProduitId,
    _i2.RechercherProduit? rechercheProduit,
    int? pharmacieId,
    _i3.Pharmacie? pharmacie,
  }) : super._(
         id: id,
         nomProduit: nomProduit,
         quantite: quantite,
         prix: prix,
         disponibilite: disponibilite,
         rechercheProduitId: rechercheProduitId,
         rechercheProduit: rechercheProduit,
         pharmacieId: pharmacieId,
         pharmacie: pharmacie,
       );

  /// Returns a shallow copy of this [Stock]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Stock copyWith({
    Object? id = _Undefined,
    String? nomProduit,
    int? quantite,
    double? prix,
    bool? disponibilite,
    int? rechercheProduitId,
    Object? rechercheProduit = _Undefined,
    Object? pharmacieId = _Undefined,
    Object? pharmacie = _Undefined,
  }) {
    return Stock(
      id: id is int? ? id : this.id,
      nomProduit: nomProduit ?? this.nomProduit,
      quantite: quantite ?? this.quantite,
      prix: prix ?? this.prix,
      disponibilite: disponibilite ?? this.disponibilite,
      rechercheProduitId: rechercheProduitId ?? this.rechercheProduitId,
      rechercheProduit: rechercheProduit is _i2.RechercherProduit?
          ? rechercheProduit
          : this.rechercheProduit?.copyWith(),
      pharmacieId: pharmacieId is int? ? pharmacieId : this.pharmacieId,
      pharmacie: pharmacie is _i3.Pharmacie?
          ? pharmacie
          : this.pharmacie?.copyWith(),
    );
  }
}
