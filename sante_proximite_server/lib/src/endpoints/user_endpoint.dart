import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import '../generated/protocol.dart';
import '../utils/app_exceptions.dart' as app_exceptions;
import '../utils/validators.dart';
import '../auth/app_scopes.dart';
import '../auth/permission_guard.dart';

class UserEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // recupere l'identifiant du compte authentifie
  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;

    if (authUserId == null) {
      throw app_exceptions.AuthenticationException();
    }

    return authUserId;
  }

  String? _normalizeOptional(String? value) {
    final cleaned = value?.trim();
    return (cleaned == null || cleaned.isEmpty) ? null : cleaned;
  }

  // verifier les informations personnelles du profil
  void _validateProfileData({
    required String nomUtilisateur,
    required String prenomUtilisateur,
    String? telephone,
  }) {
    final nom = nomUtilisateur.trim();
    final prenom = prenomUtilisateur.trim();

    final nomRequired = Validators.required(nom, field: 'Le nom');
    if (nomRequired != null) {
      throw app_exceptions.ValidateException(nomRequired);
    }

    final nomMin = Validators.minLength(nom, 2, field: 'Le nom');
    if (nomMin != null) {
      throw app_exceptions.ValidateException(nomMin);
    }

    final nomMax = Validators.maxLength(nom, 50, field: 'Le nom');
    if (nomMax != null) {
      throw app_exceptions.ValidateException(nomMax);
    }

    final prenomRequired = Validators.required(prenom, field: 'Le prenom');
    if (prenomRequired != null) {
      throw app_exceptions.ValidateException(prenomRequired);
    }

    final prenomMin = Validators.minLength(prenom, 2, field: 'Le prenom');
    if (prenomMin != null) {
      throw app_exceptions.ValidateException(prenomMin);
    }

    final prenomMax = Validators.maxLength(prenom, 50, field: 'Le prenom');
    if (prenomMax != null) {
      throw app_exceptions.ValidateException(prenomMax);
    }

    if (telephone != null) {
      final phoneError = Validators.phone(telephone.trim());
      if (phoneError != null) {
        throw app_exceptions.ValidateException(phoneError);
      }
    }
  }

  // cree le profil applicatif lie au compte authentifie
  Future<int> createProfil(
    Session session, {
    required String nomUtilisateur,
    required String prenomUtilisateur,
    String? telephone,
  }) async {
    final authUserId = _requireAuthUserId(session);

    final normalizedNom = nomUtilisateur.trim();
    final normalizedPrenom = prenomUtilisateur.trim();
    final normalizedTelephone = _normalizeOptional(telephone);

    _validateProfileData(
      nomUtilisateur: normalizedNom,
      prenomUtilisateur: normalizedPrenom,
      telephone: normalizedTelephone,
    );

    final existingUser = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    if (existingUser != null) {
      throw app_exceptions.ConflitException(
        'Un profil utilisateur existe deja',
      );
    }

    final user = User(
      nomUtilisateur: normalizedNom,
      prenomUtilisateur: normalizedPrenom,
      telephone: normalizedTelephone,
      authUserId: authUserId,
    );

    try {
      final createUser = await User.db.insertRow(session, user);
      return createUser.id!;
    } catch (e) {
      final alreadyCreated = await User.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );

      if (alreadyCreated != null) {
        throw app_exceptions.ConflitException('Un utilisateur existe deja');
      }
      rethrow;
    }
  }

  // consulte le profil de l'utilisateur connecte
  Future<User?> getMyProfile(Session session) async {
    final authUserId = _requireAuthUserId(session);

    PermissionGuard.requireScope(
      session,
      AppScopes.profileRead,
    );

    return User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
  }

  // modifie uniquement les informations personnelles nom, prenom et telephone
  Future<User> updateMyProfile(
    Session session, {
    required String nomUtilisateur,
    required String prenomUtilisateur,
    String? telephone,
  }) async {
    final authUserId = _requireAuthUserId(session);

    PermissionGuard.requireScope(
      session,
      AppScopes.profileUpdate,
    );

    final normalizedNom = nomUtilisateur.trim();
    final normalizedPrenom = prenomUtilisateur.trim();
    final normalizedTelephone = _normalizeOptional(telephone);

    _validateProfileData(
      nomUtilisateur: normalizedNom,
      prenomUtilisateur: normalizedPrenom,
      telephone: normalizedTelephone,
    );

    final existingUser = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    if (existingUser == null) {
      throw app_exceptions.NotFoundException('Profil utilisateur introuvable');
    }

    existingUser.nomUtilisateur = normalizedNom;
    existingUser.prenomUtilisateur = normalizedPrenom;

    // si la chaine est vide ou null :conserver le telephone actuel
    // pour supprimer le numero une operation est necessaire
    if (normalizedTelephone != null) {
      existingUser.telephone = normalizedTelephone;
    }

    return User.db.updateRow(session, existingUser);
  }
}
