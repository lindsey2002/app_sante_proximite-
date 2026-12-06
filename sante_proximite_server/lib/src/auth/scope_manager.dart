import 'package:sante_proximite_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'role_scopes.dart';

// categories des comptes
enum AppRole {
  patient,
  soignant,
  pharmacien,
  responsable,
  adminGlobal,
}

enum PersonnelRole {
  soignant('SOIGNANT'),
  pharmacien('PHARMACIEN'),
  responsable('RESPONSABLE');

  final String value;

  const PersonnelRole(this.value);

  static PersonnelRole fromString(String value) {
    return PersonnelRole.values.firstWhere(
      (role) => role.value == value.trim().toUpperCase(),
      orElse: () => throw ArgumentError('Role professionnel invalide $value'),
    );
  }

  AppRole get appRole {
    switch (this) {
      case PersonnelRole.soignant:
        return AppRole.soignant;
      case PersonnelRole.pharmacien:
        return AppRole.pharmacien;
      case PersonnelRole.responsable:
        return AppRole.responsable;
    }
  }
}

// centralise la recuperation et l'attribution des scopes
class ScopeManager {
  // retourne les permissions correspondant a une categorie
  static Set<Scope> scopesForRole(AppRole role) {
    switch (role) {
      case AppRole.patient:
        return RoleScopes.patient;

      case AppRole.soignant:
        return RoleScopes.soignant;

      case AppRole.pharmacien:
        return RoleScopes.pharmacien;

      case AppRole.responsable:
        return RoleScopes.responsable;

      case AppRole.adminGlobal:
        return RoleScopes.adminGlobal;
    }
  }

  // attribution des permissions au compte authentification
  static Future<void> assignScopes(
    Session session, {
    required UuidValue authUserId,
    required AppRole role,
  }) async {
    final scopes = scopesForRole(role);

    await AuthServices.instance.authUsers.update(
      session,
      authUserId: authUserId,
      scopes: scopes,
    );
  }

  //  converti le role enregistre dans personnel_soignant en categorie
  // utilise par le systeme de scopes
  static AppRole professionalRoleFromString(String role) {
    return PersonnelRole.fromString(role).appRole;
  }

  // retourner les categories d'un compte patient et de l'administrateur adminGlobal
  static AppRole patientRole() {
    return AppRole.patient;
  }

  static AppRole adminRole() {
    return AppRole.adminGlobal;
  }

  // attribution des scopes a un membre du personnel apres verification de son
  // role et de son attachement
  static Future<void> assignProfessionalScopes(
    Session session, {
    required UuidValue authUserId,
  }) async {
    final user = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    if (user == null) {
      throw Exception('utilisateur introuvable');
    }
    // retrouver le profil professionnel
    final personnel = await PersonnelSoignant.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(user.id!),
    );

    if (personnel == null) {
      throw Exception('profil professionnel introuvable');
    }

    final hasHopital = personnel.hopitalId != null;
    final hasPharmacie = personnel.pharmacieId != null;
    final personnelRole = PersonnelRole.fromString(personnel.role);

    // verifier la coherence entre role et structure
    switch (personnelRole) {
      case PersonnelRole.soignant:
        if (!hasHopital || hasPharmacie) {
          throw Exception('un soignant doit etre rattache a un hopital');
        }
      case PersonnelRole.pharmacien:
        if (!hasPharmacie || hasHopital) {
          throw Exception('un pharmacien doit etre rattache a une pharmacie');
        }
      case PersonnelRole.responsable:
        if (hasPharmacie == hasHopital) {
          throw Exception('un responsable doit etre rattache a une seule structure');
        }
    }
    await assignScopes(session, authUserId: authUserId, role: personnelRole.appRole);
  }
}
