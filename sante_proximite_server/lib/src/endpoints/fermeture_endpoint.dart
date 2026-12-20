import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import '../generated/protocol.dart';
import '../auth/app_scopes.dart';
import '../utils/app_exceptions.dart';

class FermetureEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // verifier les droits de gestion des fermetures
  void _exigerGestion(Session session) {
    final scopes = session.authenticated!.scopes;

    if (!scopes.contains(AppScopes.scheduleManage) &&
        !scopes.contains(AppScopes.structureManage)) {
      throw AuthorizationException(
        "vous n'avez pas les droits pour gerer les fermetures",
      );
    }
  }

  // verification l'utilisateur == l'administrateur
  bool _estAdminGlobal(Session session) {
    return session.authenticated!.scopes.contains(AppScopes.structureManage);
  }

  // recuperer le personnel associe au compte connecte
  Future<PersonnelSoignant> _getResponsableConnecte(Session session) async {
    final authUserId = session.authenticated!.userIdentifier;

    final user = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(UuidValue.fromString(authUserId)),
    );

    if (user == null) {
      throw NotFoundException("Utilisateur introuvable");
    }

    final personnel = await PersonnelSoignant.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(user.id),
    );

    if (personnel == null || personnel.role != 'RESPONSABLE') {
      throw AuthorizationException(
        "Seul un responsable peut effectuer cette operation",
      );
    }
    return personnel;
  }

  // verifier l'acces a un hopital
  Future<void> _verifierAccesHopital(Session session, int hopitalId) async {
    if (_estAdminGlobal(session)) return;

    final personnel = await _getResponsableConnecte(session);

    if (personnel.hopitalId != hopitalId) {
      throw AuthorizationException(
        "Vous ne pouvez pas gerer les fermetures de cet hopital",
      );
    }
  }

  // verifier l'acces du responsable a une pharmacie
  Future<void> _verifierAccesPharmacie(Session session, int pharmacieId) async {
    if (_estAdminGlobal(session)) return;

    final personnel = await _getResponsableConnecte(session);

    if (personnel.pharmacieId != pharmacieId) {
      throw AuthorizationException(
        "Vous ne pouvez pas gerer les fermetures de cette pharmacie",
      );
    }
  }

  // creer une fermeture
  Future<Fermeture> creerFermeture(
    Session session, {
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String motif,
    int? hopitalId,
    int? pharmacieId,
  }) async {
    _exigerGestion(session);

    if ((hopitalId == null && pharmacieId == null) ||
        (hopitalId != null && pharmacieId != null)) {
      throw ValidateException(
        "Une fermeture doit conserver un seul etablissement",
      );
    }

    if (dateFin.isBefore(dateDebut) || dateFin.isAtSameMomentAs(dateDebut)) {
      throw ValidateException(
        "La date de fin doit etre posterieure a la date de debut",
      );
    }

    if (titre.trim().isEmpty ||
        description.trim().isEmpty ||
        motif.trim().isEmpty) {
      throw ValidateException(
        "le titre, la description et le motif sont obligatoire",
      );
    }

    if (hopitalId != null) {
      await _verifierAccesHopital(session, hopitalId);

      final hopital = await Hopital.db.findById(session, hopitalId);

      if (hopital == null) {
        throw NotFoundException("Hopital introuvable");
      }
    }

    if (pharmacieId != null) {
      await _verifierAccesPharmacie(session, pharmacieId);

      final pharmacie = await Pharmacie.db.findById(session, pharmacieId);

      if (pharmacie == null) {
        throw NotFoundException("Pharmacie introuvable.");
      }
    }

    final fermeture = Fermeture(
      titre: titre.trim(),
      description: description.trim(),
      dateDebut: dateDebut,
      dateFin: dateFin,
      typeEvenement: 'FERMETURE',
      motif: motif.trim(),
      hopitalId: hopitalId,
      pharmacieId: pharmacieId,
    );

    await _verifierAbsenceChevauchement(
      session,
      dateDebut: dateDebut,
      dateFin: dateFin,
      hopitalId: hopitalId,
      pharmacieId: pharmacieId,
    );
    return await Fermeture.db.insertRow(session, fermeture);
  }

  // consulter une fermeture par son identifiant
  Future<Fermeture> getFermetureById(Session session, int fermetureId) async {
    _exigerGestion(session);

    final fermeture = await Fermeture.db.findById(session, fermetureId);

    if (fermeture == null) {
      throw NotFoundException("Fermeture introuvable.");
    }

    if (fermeture.hopitalId != null) {
      await _verifierAccesHopital(session, fermeture.hopitalId!);
    } else if (fermeture.pharmacieId != null) {
      await _verifierAccesPharmacie(session, fermeture.pharmacieId!);
    }
    return fermeture;
  }

  // consulter les fermetures d'une structure
  Future<List<Fermeture>> getFermeturesByStructure(
    Session session, {
    int? hopitalId,
    int? pharmacieId,
  }) async {
    _exigerGestion(session);

    if ((hopitalId == null && pharmacieId == null) ||
        (hopitalId != null && pharmacieId != null)) {
      throw ValidateException(
        "Indiquez un seul etablissement",
      );
    }

    if (hopitalId != null) {
      await _verifierAccesHopital(session, hopitalId);

      return Fermeture.db.find(
        session,
        where: (t) => t.hopitalId.equals(hopitalId),
        orderBy: (t) => t.dateDebut,
      );
    }

    await _verifierAccesPharmacie(session, pharmacieId!);

    return Fermeture.db.find(
      session,
      where: (t) => t.pharmacieId.equals(pharmacieId),
      orderBy: (t) => t.dateDebut,
    );
  }

  // modifier une fermeture
  Future<Fermeture> modifierFermeture(
    Session session, {
    required int fermetureId,
    required String titre,
    required String description,
    required DateTime dateDebut,
    required DateTime dateFin,
    required String motif,
  }) async {
    _exigerGestion(session);

    final fermeture = await Fermeture.db.findById(session, fermetureId);

    if (fermeture == null) {
      throw NotFoundException("Fermeture introuvable.");
    }

    if (fermeture.hopitalId != null) {
      await _verifierAccesHopital(session, fermeture.hopitalId!);
    } else if (fermeture.pharmacieId != null) {
      await _verifierAccesPharmacie(session, fermeture.pharmacieId!);
    } else {
      throw ValidateException(
        " cette fermeture  n'est rattache a aucun etablissement",
      );
    }

    if (titre.trim().isEmpty ||
        description.trim().isEmpty ||
        motif.trim().isEmpty) {
      throw ValidateException(
        "le titre, la descrition et le motif sont obligatoires",
      );
    }

    if (!dateFin.isAfter(dateDebut)) {
      throw ValidateException(
        "la date de fin doit etre posterieure a la date de debut",
      );
    }

    final fermetureModifiee = fermeture.copyWith(
      titre: titre.trim(),
      description: description.trim(),
      motif: motif.trim(),
      dateDebut: dateDebut,
      dateFin: dateFin,
    );

    await _verifierAbsenceChevauchement(
      session,
      dateDebut: dateDebut,
      dateFin: dateFin,
      hopitalId: fermeture.hopitalId,
      fermetureIdExclue: fermetureId,
      pharmacieId: fermeture.pharmacieId
    );
    return Fermeture.db.updateRow(session, fermetureModifiee);
  }

  // supprimer une fermeture
  Future<void> supprimerFermeture(Session session, int fermetureId) async {
    _exigerGestion(session);

    final fermeture = await Fermeture.db.findById(session, fermetureId);

    if (fermeture == null) {
      throw NotFoundException("Fermeture introuvable.");
    }

    if (fermeture.hopitalId != null) {
      await _verifierAccesHopital(session, fermeture.hopitalId!);
    } else if (fermeture.pharmacieId != null) {
      await _verifierAccesPharmacie(session, fermeture.pharmacieId!);
    } else {
      throw ValidateException(
        " cette fermeture  n'est rattache a aucun etablissement",
      );
    }
    await Fermeture.db.deleteRow(session, fermeture);
  }

  // cette methode detecte les chevauchements entre les dates
  Future<void> _verifierAbsenceChevauchement(
    Session session, {
    required DateTime dateDebut,
    required DateTime dateFin,
    int? hopitalId,
    int? pharmacieId,
    int? fermetureIdExclue,
  }) async {
    if ((hopitalId == null && pharmacieId == null) ||
        (hopitalId != null && pharmacieId != null)) {
      throw ValidateException(
        "Indiquez un seul etablissement",
      );
    }

    final chevauchement = await Fermeture.db.findFirstRow(
      session,
      where: (t) {
        final periode =
           (t.dateDebut < dateFin) & (t.dateFin > dateDebut);

        final memeStructure = hopitalId != null
            ? t.hopitalId.equals(hopitalId)
            : t.pharmacieId.equals(pharmacieId);

        if (fermetureIdExclue != null) {
          return periode & memeStructure & t.id.notEquals(fermetureIdExclue);
        }
        return periode & memeStructure;
      },
    );

    if (chevauchement != null) {
      throw ValidateException(
        "une autre fermeture existe deja sur cette periode",
      );
    }
  }
}
