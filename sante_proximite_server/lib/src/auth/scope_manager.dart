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
}
