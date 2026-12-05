class AppExceptions implements Exception {
  final String message;
  final String code;
  final int statusCode;

  const AppExceptions({
    required this.message,
    required this.code,
    required this.statusCode,
  });

  @override
  String toString() => message;
}

// erreur de validation des donnees incorrecte
class ValidateException extends AppExceptions {
  ValidateException(String message)
    : super(
        message: message,
        code: 'VALIDATION_ERROR',
        statusCode: 400,
      );
}

// erreur d'authentification : utilisateur non connecte
class AuthenticationException extends AppExceptions {
  AuthenticationException([
    String message = 'Authentification requise',
  ]) : super(message: message, code: 'AUTHENTICATION_ERROR', statusCode: 401);
}

// erreur d'authentification : acces refuse
class AuthorizationException extends AppExceptions {
  AuthorizationException([
    String message = 'Vous n\'avez pas l\'autorisation necessaire',
  ]) : super(message: message, code: 'AUTHORIZATION_ERROR', statusCode: 403);
}

// element introuvable
class NotFoundException extends AppExceptions {
  NotFoundException([
    String message = 'Ressource introuvable',
  ]) : super(message: message, code: 'NOT_FOUND', statusCode: 404);
}

// ressource deja existante ou conflit
class ConflitException extends AppExceptions {
  ConflitException([
    String message = 'Un conflit est survenu',
  ]) : super(message: message, code: 'CONFLIT', statusCode: 409);
}

// erreur interne du serveur
class InternalServerException extends AppExceptions {
  InternalServerException([
    String message = 'Une erreur interne est survenue',
  ]) : super(message: message, code: 'INTERNAL_SERVER_ERROR', statusCode: 500);
}