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
import '../greetings/structure_de_sante.dart' as _i2;
import 'package:sante_proximite_server/src/generated/protocol.dart' as _i3;

abstract class StructureDeSanteAvecDistance
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  StructureDeSanteAvecDistance._({
    required this.structureDeSante,
    this.distanceKm,
  });

  factory StructureDeSanteAvecDistance({
    required _i2.StructureDeSante structureDeSante,
    double? distanceKm,
  }) = _StructureDeSanteAvecDistanceImpl;

  factory StructureDeSanteAvecDistance.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StructureDeSanteAvecDistance(
      structureDeSante: _i3.Protocol().deserialize<_i2.StructureDeSante>(
        jsonSerialization['structureDeSante'],
      ),
      distanceKm: (jsonSerialization['distanceKm'] as num?)?.toDouble(),
    );
  }

  _i2.StructureDeSante structureDeSante;

  double? distanceKm;

  /// Returns a shallow copy of this [StructureDeSanteAvecDistance]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StructureDeSanteAvecDistance copyWith({
    _i2.StructureDeSante? structureDeSante,
    double? distanceKm,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StructureDeSanteAvecDistance',
      'structureDeSante': structureDeSante.toJson(),
      if (distanceKm != null) 'distanceKm': distanceKm,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StructureDeSanteAvecDistance',
      'structureDeSante': structureDeSante.toJsonForProtocol(),
      if (distanceKm != null) 'distanceKm': distanceKm,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StructureDeSanteAvecDistanceImpl extends StructureDeSanteAvecDistance {
  _StructureDeSanteAvecDistanceImpl({
    required _i2.StructureDeSante structureDeSante,
    double? distanceKm,
  }) : super._(
         structureDeSante: structureDeSante,
         distanceKm: distanceKm,
       );

  /// Returns a shallow copy of this [StructureDeSanteAvecDistance]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StructureDeSanteAvecDistance copyWith({
    _i2.StructureDeSante? structureDeSante,
    Object? distanceKm = _Undefined,
  }) {
    return StructureDeSanteAvecDistance(
      structureDeSante: structureDeSante ?? this.structureDeSante.copyWith(),
      distanceKm: distanceKm is double? ? distanceKm : this.distanceKm,
    );
  }
}
