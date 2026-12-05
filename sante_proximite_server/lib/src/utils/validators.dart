class Validators {
  // validation d'un champ de saisie obligatoire
  static String? required(String? value, {String field = 'Ce champ '}) {
    if (value == null || value.trim().isEmpty) {
      return '$field est obligatoire.';
    }
    return null;
  }

  // validation de la longueur minimale
  static String? minLength(
    String? value,
    int min, {
    String field = 'Ce champ ',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$field est obligatoire.';
    }

    if (value.trim().length < min) {
      return '$field est trop curt. Minimum: $min caracteres.';
    }
    return null;
  }

  // validation de la longueur maxi
  static String? maxLength(
    String? value,
    int max, {
    String field = 'Ce champ ',
  }) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    if (value.trim().length > max) {
      return '$field est trop long. Maximum est $max caracteres.';
    }
    return null;
  }

  // validation des numeros de telephone
  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Le numero de telephone est obligatoire.';
    }

    final phone = value.replaceAll(RegExp(r'[\s().-]'), '');

    if (!RegExp(r'^\+?[0-9]{8,15}$').hasMatch(phone)) {
      return 'Numero de telephone incorrect. Verifier le format.';
    }
    return null;
  }

  // validation d'un nombre positif
  static String? positiveNumber(
    num? value, {
    String field = 'La valeur ',
  }) {
    if (value == null) {
      return '$field est obligatoire.';
    }

    if (value <= 0) {
      return '$field doit etre superieur a zero.';
    }
    return null;
  }

  // validation d'un nombre positif ou nul
  static String? nonNegativeNumber(
    num? value, {
    String field = 'La valeur ',
  }) {
    if (value == null) {
      return '$field est obligatoire';
    }

    if (value < 0) {
      return '$field ne peut pas etre negatif.';
    }
    return null;
  }

  // validation d'une adresse e-mail
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'L adresse email est obligatoire';
    }

    final pattern = RegExp(
      r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]{2,}$',
    );
    if (!pattern.hasMatch(value.trim())) {
      return 'Adresse email incorrect';
    }
    return null;
  }

  // validation des coordonnees gps
  static String? latitude(double? value) {
    if (value == null) {
      return 'la latitude est obligatoire';
    }

    if (value < -90 || value > 90) {
      return 'la latitude est incorrecte. elle doit etre comprise entre -90 et 90';
    }
    return null;
  }

  static String? longitude(double? value) {
    if (value == null) {
      return 'la longitude est obligatoire';
    }

    if (value < -180 || value > 180) {
      return 'la longitude est incorrecte. elle doit etre comprise entre -180 et 180';
    }
    return null;
  }

  static String? distance(double? value) {
    if (value == null) {
      return 'le rayon de recherche est obligatoire';
    }

    if (value <= 0) {
      return 'le rayon de recherche doit etre superieur a 0';
    }

    if (value > 100) {
      return 'le rayon de recherche est trop eleve, il doit etre superieur ou egal a 100km';
    }
    return null;
  }

  // validation d'une distance
  static String? dateNotInPast(DateTime? value, {String field = 'La date '}) {
    if (value == null) {
      return '$field est obligatoire';
    }

    final today = DateTime.now();
    final date = DateTime(value.year, value.month, value.day);
    final currentDay = DateTime(today.year, today.month, today.day);

    if (date.isBefore(currentDay)) {
      return '$field ne peut pas etre dans le passe';
    }
    return null;
  }
}
