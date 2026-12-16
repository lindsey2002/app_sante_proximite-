import 'package:serverpod/serverpod.dart';
import '../utils/app_exceptions.dart';

class PermissionGuard {

  // verifie qu'un utilisateur possede une permissions precise
  static void requireScope(
    Session session,
    Scope requiredScopes,
  ) {
    final authentication = session.authenticated;

    if (authentication == null) {
      throw AuthenticationException();
    }
    if (!authentication.scopes.contains(requiredScopes)) {
      throw AuthenticationException();
    }
  }

  // verifie que l'utilisateur possede toutes les permissions demandees
  static void requireAllScopes(
    Session session,
    Set<Scope> requiredScopes,
  ) {
    final authentication = session.authenticated;

    if (authentication == null) {
      throw AuthenticationException();
    }

    if (!requiredScopes.every(authentication.scopes.contains)) {
      throw AuthenticationException();
    }
  }

  // verifie que l'utilisateur possede au moins une permission
  static void requireAnyScope(
    Session session,
    Set<Scope> requiredScopes,
  ) {
    final authentication = session.authenticated;

    if (authentication == null) {
      throw AuthenticationException();
    }

    if (!requiredScopes.any(authentication.scopes.contains)) {
      throw AuthenticationException();
    }
  }
}
