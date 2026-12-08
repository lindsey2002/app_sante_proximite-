import 'package:sante_proximite_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'role_scopes.dart';
import '../utils/app_exceptions.dart';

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
  static Future<void> _assignScopes(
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

  static Future<void> assignPatientScopes(
    Session session, {
    required UuidValue authUserId,
  }) async {
    await _assignScopes(
      session,
      authUserId: authUserId,
      role: AppRole.patient,
    );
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
      throw NotFoundException('utilisateur introuvable');
    }
    // retrouver le profil professionnel
    final personnel = await PersonnelSoignant.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(user.id!), // a verifier
    );

    if (personnel == null) {
      throw NotFoundException('profil professionnel introuvable');
    }

    final hasHopital = personnel.hopitalId != null;
    final hasPharmacie = personnel.pharmacieId != null;
    final personnelRole = PersonnelRole.fromString(personnel.role);

    // verifier la coherence entre role et structure
    switch (personnelRole) {
      case PersonnelRole.soignant:
        if (!hasHopital || hasPharmacie) {
          throw ValidateException(
            'un soignant doit etre rattache a un hopital',
          );
        }
        break;
      case PersonnelRole.pharmacien:
        if (!hasPharmacie || hasHopital) {
          throw ValidateException(
            'un pharmacien doit etre rattache a une pharmacie',
          );
        }
        break;
      case PersonnelRole.responsable:
        if (hasPharmacie == hasHopital) {
          throw ValidateException(
            'un responsable doit etre rattache a une seule structure',
          );
        }
        break;
    }

    await _assignScopes(
      session,
      authUserId: authUserId,
      role: personnelRole.appRole,
    );
  }

  static Future<void> replaceScopesAndRevokeTokens(
    Session session, {
    required UuidValue authUserId,
    required AppRole role,
  }) async {
    
    // remplace les anciennes permissions
    await _assignScopes(
      session,
      authUserId: authUserId,
      role: role,
    );
    
    // revoque les jetons inexistants
    await AuthServices.instance.tokenManager.revokeAllTokens(
      session,
      authUserId: authUserId,
    );
  }
}
