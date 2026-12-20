import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../auth/permission_guard.dart';
import '../auth/app_scopes.dart';
import '../utils/app_exceptions.dart';

class StructureDeSanteEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // consulter un hopital a partir de son identifiant
  Future<Hopital> getHopitalById(
    Session session,
    int hopitalId,
  ) async {
    PermissionGuard.requireScope(
      session,
      AppScopes.structureRead,
    );

    await _verifierAccesHopital(session, hopitalId);

    final hopital = await Hopital.db.findById(session, hopitalId);
    if (hopital == null) {
      throw NotFoundException("Hopital introuvable");
    }
    return hopital;
  }

  // consulter une pharmacie par son identifiant
  Future<Pharmacie> getPharmacieById(
    Session session,
    int pharmacieId,
  ) async {
    PermissionGuard.requireScope(session, AppScopes.structureRead);

    await _verifierAccesPharmacie(session, pharmacieId);

    final pharmacie = await Pharmacie.db.findById(session, pharmacieId);
    if (pharmacie == null) {
      throw NotFoundException("Pharmacie introuvable");
    }
    return pharmacie;
  }

  // recuperer les hopitaux actifs
  Future<List<Hopital>> getHopitauxActifs(Session session) async {
    PermissionGuard.requireScope(session, AppScopes.structureRead);

    return await Hopital.db.find(
      session,
      where: (t) => t.estActif.equals(true),
      orderBy: (t) => t.nomEtablissement,
    );
  }

  // recuperer les pharmacies actives
  Future<List<Pharmacie>> getPharmaciesActives(Session session) async {
    PermissionGuard.requireScope(session, AppScopes.structureRead);

    return await Pharmacie.db.find(
      session,
      where: (t) => t.estActif.equals(true),
      orderBy: (t) => t.nomEtablissement,
    );
  }

  // modifier  un hopital
  Future<Hopital> modifierHopital(
    Session session, {
    required int hopitalId,
    required String nomEtablissement,
    required String adresse,
    required double latitude,
    required double longitude,
    String? telephone,
    required String email,
    required bool urgences24h,
    required int capaciteLits,
    required String specialites,
    required String description,
    required String typeHopital,
  }) async {
    PermissionGuard.requireScope(session, AppScopes.structureManage);

    await _verifierAccesHopital(session, hopitalId);

    final hopital = await Hopital.db.findById(session, hopitalId);
    if (hopital == null) {
      throw NotFoundException("Hôpital introuvable.");
    }

    if (nomEtablissement.trim().isEmpty ||
        adresse.trim().isEmpty ||
        email.trim().isEmpty ||
        specialites.trim().isEmpty ||
        description.trim().isEmpty ||
        typeHopital.trim().isEmpty) {
      throw ValidateException(
        "Les champs obligatoires doivent etre renseignes.",
      );
    }

    if (capaciteLits < 0) {
      throw ValidateException("Le nombre de lits ne peut pas etre negatif.");
    }

    if (latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      throw ValidateException("Les coordonnees gegraphiques sont invalides");
    }

    final hopitalModifie = hopital.copyWith(
      nomEtablissement: nomEtablissement.trim(),
      adresse: adresse.trim(),
      latitude: latitude,
      longitude: longitude,
      telephone: telephone ?? hopital.telephone,
      email: email.trim(),
      urgences24h: urgences24h,
      capaciteLits: capaciteLits,
      specialites: specialites.trim(),
      description: description.trim(),
      typeHopital: typeHopital.trim(),
    );

    return await Hopital.db.updateRow(session, hopitalModifie);
  }

  // modifier une pharmacie
  Future<Pharmacie> modifierPharmacie(
    Session session, {
    required int pharmacieId,
    required String nomEtablissement,
    required String adresse,
    required double latitude,
    required double longitude,
    String? telephone,
    required String email,
    required bool pharmacieDeGarde,
    required bool statutOuverture,
    required String numeroLicence,
  }) async {
    PermissionGuard.requireScope(session, AppScopes.structureManage);

    await _verifierAccesPharmacie(session, pharmacieId);
    final pharmacie = await Pharmacie.db.findById(session, pharmacieId);

    if (pharmacie == null) {
      throw NotFoundException("Pharmacie introuvable.");
    }

    if (nomEtablissement.trim().isEmpty ||
        adresse.trim().isEmpty ||
        email.trim().isEmpty ||
        numeroLicence.trim().isEmpty) {
      throw ValidateException(
        "Les champs obligatoires doivent etre renseignes.",
      );
    }

    if (latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      throw ValidateException("Les coordonnees gegraphiques sont invalides");
    }

    final pharmacieModifie = pharmacie.copyWith(
      nomEtablissement: nomEtablissement.trim(),
      adresse: adresse.trim(),
      latitude: latitude,
      longitude: longitude,
      telephone: telephone ?? pharmacie.telephone,
      email: email.trim(),
      pharmacieDeGarde: pharmacieDeGarde,
      statutOuverture: statutOuverture,
      numeroLicence: numeroLicence.trim(),
    );

    return await Pharmacie.db.updateRow(session, pharmacieModifie);
  }

  // creation d'un hopital
  Future<Hopital> creerHopital(
    Session session, {
    required int hopitalId,
    required String nomEtablissement,
    required String adresse,
    required double latitude,
    required double longitude,
    String? telephone,
    required String email,
    required bool urgences24h,
    required int capaciteLits,
    required String specialites,
    required String description,
    required String typeHopital,
  }) async {
    PermissionGuard.requireScope(session, AppScopes.structureManage);

    if (!_estAdminGlobal(session)) {
      throw AuthorizationException("Seul un administrateur global peut créer une structure.");
    }

    if (nomEtablissement.trim().isEmpty ||
        adresse.trim().isEmpty ||
        email.trim().isEmpty ||
        specialites.trim().isEmpty ||
        description.trim().isEmpty ||
        typeHopital.trim().isEmpty) {
      throw ValidateException(
        "Les champs obligatoires doivent etre renseignes.",
      );
    }

    if (capaciteLits < 0) {
      throw ValidateException("Le nombre de lits ne peut pas etre negatif.");
    }

    if (latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      throw ValidateException("Les coordonnees gegraphiques sont invalides");
    }

    final nouvelHopital = Hopital(
      nomEtablissement: nomEtablissement.trim(),
      adresse: adresse.trim(),
      latitude: latitude,
      longitude: longitude,
      telephone: telephone?.trim(),
      email: email.trim(),
      estActif: true,
      statutValidation: 'VALIDEE',
      urgences24h: urgences24h,
      capaciteLits: capaciteLits,
      specialites: specialites.trim(),
      description: description.trim(),
      typeHopital: typeHopital.trim(),
    );

    return await Hopital.db.insertRow(session, nouvelHopital);
  }

  // creation d'une pharmacie
  Future<Pharmacie> creerPharmacie(
    Session session, {
    required String nomEtablissement,
    required String adresse,
    required double latitude,
    required double longitude,
    String? telephone,
    required String email,
    required bool pharmacieDeGarde,
    required bool statutOuverture,
    required String numeroLicence,
  }) async {
    PermissionGuard.requireScope(session, AppScopes.structureManage);

    if (!_estAdminGlobal(session)) {
      throw AuthorizationException("Seul un administrateur global peut créer une structure.");
    }
    
    if (nomEtablissement.trim().isEmpty ||
        adresse.trim().isEmpty ||
        email.trim().isEmpty ||
        numeroLicence.trim().isEmpty) {
      throw ValidateException(
        "Les champs obligatoires doivent etre renseignes.",
      );
    }

    if (latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      throw ValidateException("Les coordonnees gegraphiques sont invalides");
    }

    final nouvelPharmacie = Pharmacie(
      nomEtablissement: nomEtablissement.trim(),
      adresse: adresse.trim(),
      latitude: latitude,
      longitude: longitude,
      telephone: telephone?.trim(),
      email: email.trim(),
      estActif: true,
      statutValidation: 'VALIDEE',
      pharmacieDeGarde: pharmacieDeGarde,
      statutOuverture: statutOuverture,
      numeroLicence: numeroLicence.trim(),
    );

    return await Pharmacie.db.insertRow(session, nouvelPharmacie);
  }

  // desactivation d'une structure hopital et ou pharmacie
  Future<Hopital> desactiverHopital(Session session, int hopitalId) async {
    PermissionGuard.requireScope(session, AppScopes.structureManage);
    await _verifierAccesHopital(session, hopitalId);

    final hopital = await Hopital.db.findById(session, hopitalId);

    if (hopital == null) {
      throw NotFoundException("Hôpital introuvable.");
    }

    if (!hopital.estActif) {
      throw ValidateException("Cet hôpital est déjà désactivé.");
    }

    final hopitalDesactive = hopital.copyWith(estActif: false);

    return await Hopital.db.updateRow(session, hopitalDesactive);
  }

  Future<Hopital> desactiverPharmacie(Session session, int pharmacieId) async {
    PermissionGuard.requireScope(session, AppScopes.structureManage);
    await _verifierAccesPharmacie(session, pharmacieId);

    final pharmacie = await Hopital.db.findById(session, pharmacieId);

    if (pharmacie == null) {
      throw NotFoundException("Hôpital introuvable.");
    }

    if (!pharmacie.estActif) {
      throw ValidateException("Cet hôpital est déjà désactivé.");
    }

    final pharmacieDesactive = pharmacie.copyWith(estActif: false);

    return await Hopital.db.updateRow(session, pharmacieDesactive);
  }

  // verifier si l'utilisateur connecte est l'administrateur
  bool _estAdminGlobal(Session session) {
    return session.authenticated!.scopes.contains(AppScopes.accountManage);
  }

  // recuperer le personnel soignant associe au compte connecte
  Future<PersonnelSoignant> _getPersonnelConnecte(Session session) async {
    final authUserId = session.authenticated!.userIdentifier;

    final user = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(UuidValue.fromString(authUserId)),
    );

    if (user == null) {
      throw NotFoundException("Utilisateur introuvable.");
    }

    final personnel = await PersonnelSoignant.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(user.id!),
    );

    if (personnel == null) {
      throw NotFoundException("Aucun personnel associe a ce compte.");
    }

    if (personnel.role != 'RESPONSABLE') {
      throw NotFoundException(
        "Seul un responsable peut effectuer cette operation.",
      );
    }

    return personnel;
  }

  // verifier l'acces du responsable a un hopital
  Future<void> _verifierAccesHopital(Session session, int hopitalId) async {
    if (_estAdminGlobal(session)) return;

    final personnel = await _getPersonnelConnecte(session);

    if (personnel.hopitalId != hopitalId) {
      throw AuthorizationException("Vous ne pouvez pas acceder a cet hopital");
    }
  }

  // verifier l'acces du responsable a une pharmacie
  Future<void> _verifierAccesPharmacie(Session session, int pharmacieId) async {
    if (_estAdminGlobal(session)) return;

    final personnel = await _getPersonnelConnecte(session);

    if (personnel.pharmacieId != pharmacieId) {
      throw AuthorizationException(
        "Vous ne pouvez pas acceder a cette pharmacie",
      );
    }
  }
}
