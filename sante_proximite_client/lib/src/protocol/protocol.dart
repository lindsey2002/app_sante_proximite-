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
import 'greetings/fermeture.dart' as _i2;
import 'greetings/rendez_vous.dart' as _i3;
import 'greetings/evenement.dart' as _i4;
import 'greetings/greeting.dart' as _i5;
import 'greetings/hopital.dart' as _i6;
import 'greetings/ordonnance.dart' as _i7;
import 'greetings/personnel_soignant.dart' as _i8;
import 'greetings/pharmacie.dart' as _i9;
import 'greetings/point_de_service_avec_distance.dart' as _i10;
import 'greetings/profil_patient.dart' as _i11;
import 'greetings/rechercher_produit.dart' as _i12;
import 'greetings/stock.dart' as _i13;
import 'greetings/structure_de_sante.dart' as _i14;
import 'greetings/user.dart' as _i15;
import 'package:sante_proximite_client/src/protocol/greetings/fermeture.dart'
    as _i16;
import 'package:sante_proximite_client/src/protocol/greetings/hopital.dart'
    as _i17;
import 'package:sante_proximite_client/src/protocol/greetings/pharmacie.dart'
    as _i18;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i19;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i20;
export 'greetings/fermeture.dart';
export 'greetings/rendez_vous.dart';
export 'greetings/evenement.dart';
export 'greetings/greeting.dart';
export 'greetings/hopital.dart';
export 'greetings/ordonnance.dart';
export 'greetings/personnel_soignant.dart';
export 'greetings/pharmacie.dart';
export 'greetings/point_de_service_avec_distance.dart';
export 'greetings/profil_patient.dart';
export 'greetings/rechercher_produit.dart';
export 'greetings/stock.dart';
export 'greetings/structure_de_sante.dart';
export 'greetings/user.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.Fermeture) {
      return _i2.Fermeture.fromJson(data) as T;
    }
    if (t == _i3.RendezVous) {
      return _i3.RendezVous.fromJson(data) as T;
    }
    if (t == _i4.Evenement) {
      return _i4.Evenement.fromJson(data) as T;
    }
    if (t == _i5.Greeting) {
      return _i5.Greeting.fromJson(data) as T;
    }
    if (t == _i6.Hopital) {
      return _i6.Hopital.fromJson(data) as T;
    }
    if (t == _i7.Ordonnance) {
      return _i7.Ordonnance.fromJson(data) as T;
    }
    if (t == _i8.PersonnelSoignant) {
      return _i8.PersonnelSoignant.fromJson(data) as T;
    }
    if (t == _i9.Pharmacie) {
      return _i9.Pharmacie.fromJson(data) as T;
    }
    if (t == _i10.StructureDeSanteAvecDistance) {
      return _i10.StructureDeSanteAvecDistance.fromJson(data) as T;
    }
    if (t == _i11.ProfilPatient) {
      return _i11.ProfilPatient.fromJson(data) as T;
    }
    if (t == _i12.RechercherProduit) {
      return _i12.RechercherProduit.fromJson(data) as T;
    }
    if (t == _i13.Stock) {
      return _i13.Stock.fromJson(data) as T;
    }
    if (t == _i14.StructureDeSante) {
      return _i14.StructureDeSante.fromJson(data) as T;
    }
    if (t == _i15.User) {
      return _i15.User.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Fermeture?>()) {
      return (data != null ? _i2.Fermeture.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.RendezVous?>()) {
      return (data != null ? _i3.RendezVous.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Evenement?>()) {
      return (data != null ? _i4.Evenement.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Greeting?>()) {
      return (data != null ? _i5.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Hopital?>()) {
      return (data != null ? _i6.Hopital.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.Ordonnance?>()) {
      return (data != null ? _i7.Ordonnance.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.PersonnelSoignant?>()) {
      return (data != null ? _i8.PersonnelSoignant.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Pharmacie?>()) {
      return (data != null ? _i9.Pharmacie.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.StructureDeSanteAvecDistance?>()) {
      return (data != null
              ? _i10.StructureDeSanteAvecDistance.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i11.ProfilPatient?>()) {
      return (data != null ? _i11.ProfilPatient.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.RechercherProduit?>()) {
      return (data != null ? _i12.RechercherProduit.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.Stock?>()) {
      return (data != null ? _i13.Stock.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.StructureDeSante?>()) {
      return (data != null ? _i14.StructureDeSante.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.User?>()) {
      return (data != null ? _i15.User.fromJson(data) : null) as T;
    }
    if (t == List<_i16.Fermeture>) {
      return (data as List).map((e) => deserialize<_i16.Fermeture>(e)).toList()
          as T;
    }
    if (t == List<_i17.Hopital>) {
      return (data as List).map((e) => deserialize<_i17.Hopital>(e)).toList()
          as T;
    }
    if (t == List<_i18.Pharmacie>) {
      return (data as List).map((e) => deserialize<_i18.Pharmacie>(e)).toList()
          as T;
    }
    try {
      return _i19.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i20.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.Fermeture => 'Fermeture',
      _i3.RendezVous => 'RendezVous',
      _i4.Evenement => 'Evenement',
      _i5.Greeting => 'Greeting',
      _i6.Hopital => 'Hopital',
      _i7.Ordonnance => 'Ordonnance',
      _i8.PersonnelSoignant => 'PersonnelSoignant',
      _i9.Pharmacie => 'Pharmacie',
      _i10.StructureDeSanteAvecDistance => 'StructureDeSanteAvecDistance',
      _i11.ProfilPatient => 'ProfilPatient',
      _i12.RechercherProduit => 'RechercherProduit',
      _i13.Stock => 'Stock',
      _i14.StructureDeSante => 'StructureDeSante',
      _i15.User => 'User',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'sante_proximite.',
        '',
      );
    }

    switch (data) {
      case _i2.Fermeture():
        return 'Fermeture';
      case _i3.RendezVous():
        return 'RendezVous';
      case _i4.Evenement():
        return 'Evenement';
      case _i5.Greeting():
        return 'Greeting';
      case _i6.Hopital():
        return 'Hopital';
      case _i7.Ordonnance():
        return 'Ordonnance';
      case _i8.PersonnelSoignant():
        return 'PersonnelSoignant';
      case _i9.Pharmacie():
        return 'Pharmacie';
      case _i10.StructureDeSanteAvecDistance():
        return 'StructureDeSanteAvecDistance';
      case _i11.ProfilPatient():
        return 'ProfilPatient';
      case _i12.RechercherProduit():
        return 'RechercherProduit';
      case _i13.Stock():
        return 'Stock';
      case _i14.StructureDeSante():
        return 'StructureDeSante';
      case _i15.User():
        return 'User';
    }
    className = _i19.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i20.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Fermeture') {
      return deserialize<_i2.Fermeture>(data['data']);
    }
    if (dataClassName == 'RendezVous') {
      return deserialize<_i3.RendezVous>(data['data']);
    }
    if (dataClassName == 'Evenement') {
      return deserialize<_i4.Evenement>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i5.Greeting>(data['data']);
    }
    if (dataClassName == 'Hopital') {
      return deserialize<_i6.Hopital>(data['data']);
    }
    if (dataClassName == 'Ordonnance') {
      return deserialize<_i7.Ordonnance>(data['data']);
    }
    if (dataClassName == 'PersonnelSoignant') {
      return deserialize<_i8.PersonnelSoignant>(data['data']);
    }
    if (dataClassName == 'Pharmacie') {
      return deserialize<_i9.Pharmacie>(data['data']);
    }
    if (dataClassName == 'StructureDeSanteAvecDistance') {
      return deserialize<_i10.StructureDeSanteAvecDistance>(data['data']);
    }
    if (dataClassName == 'ProfilPatient') {
      return deserialize<_i11.ProfilPatient>(data['data']);
    }
    if (dataClassName == 'RechercherProduit') {
      return deserialize<_i12.RechercherProduit>(data['data']);
    }
    if (dataClassName == 'Stock') {
      return deserialize<_i13.Stock>(data['data']);
    }
    if (dataClassName == 'StructureDeSante') {
      return deserialize<_i14.StructureDeSante>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_i15.User>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i19.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i20.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i19.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i20.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
