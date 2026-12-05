class Sanitizers {
  // suppression des espaces du debut et a la fin
  static String cleanText(String value) {
    return value.trim();
  }

  // suppression des espaces inutiles et multiples
  static String normalizeText(String value) {
    return value.trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  // normalise une adresse email
  static String normalizeEmail(String value){
    return value.trim().toLowerCase();
  }

  static String normalizeTelephone(String value){
    return value.replaceAll(RegExp(r'[\s().-]'), '');
  }

  static String normalizeSearchTerm(String value) {
    return value.trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  static String removeControlCharacers(String value) {
    return value.replaceAll(RegExp(r'[\x00-\x1F\x7F]'), '');
  }
}
