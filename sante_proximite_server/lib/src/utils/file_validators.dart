import 'dart:typed_data';

class FileValidators {
  static const int maxFileSize = 10 * 1024 * 1024; // ca donne 10 megaoctet

  static const List<String> allowedExtensions = [
    'pdf',
    'jpg',
    'png',
    'jpeg',
  ];

  // verifie le nom de l'extension
  static String? valideFileName(String? fileName) {
    if (fileName == null || fileName.trim().isEmpty) {
      return 'Le nom du fichier est obligatoire';
    }

    final extension = fileName.split('.').last.toLowerCase();

    if (!allowedExtensions.contains(extension)) {
      return 'Format de fichier non autorise.';
    }

    return null;
  }

  static String? valideFileSize(int? size) {
    if (size == null || size <= 0) {
      return 'La taille du fichier est incorrecte';
    }
    if (size > maxFileSize) {
      return 'Le fichier est trop volumineux. taille maximale : 10 Mo';
    }
    return null;
  }

  static String? detectFileType(Uint8List bytes) {
    if (bytes.length >= 5 &&
        bytes[0] == 0x25 &&
        bytes[1] == 0x50 &&
        bytes[2] == 0x44 &&
        bytes[3] == 0x46 &&
        bytes[4] == 0x2D) {
      return 'pdf';
    }

    if (bytes.length >= 3 &&
        bytes[0] == 0xFF &&
        bytes[1] == 0xD8 &&
        bytes[2] == 0xFF) {
      return 'jpeg';
    }

    if (bytes.length >= 8 &&
        bytes[0] == 0x89 &&
        bytes[1] == 0x50 &&
        bytes[2] == 0x4E &&
        bytes[3] == 0x47 &&
        bytes[4] == 0x0D &&
        bytes[5] == 0x0A &&
        bytes[6] == 0x1A &&
        bytes[7] == 0x0A) {
      return 'png';
    }
    return null;
  }

  static String? validateFileContent(Uint8List? bytes) {
    if (bytes == null || bytes.isEmpty) {
      return 'Impossible de lire le contenu du fichier';
    }

    final filteType = detectFileType(bytes);

    if (filteType == null) {
      return 'Le contenu du fichier est invalide ou non autorise.';
    }
    return null;
  }

  // verifie que l'extension correspond au contenu
  static String? validateExtensionMatchesContent(
    String fileName,
    Uint8List bytes,
  ) {
    final extension = fileName.split('.').last.toLowerCase();
    final fileType = detectFileType(bytes);

    if (fileType == null) {
      return 'Type de fichier non reconnu';
    }
    final compatible =
        extension == fileType || (extension == 'jpg' && fileType == 'jpeg');
    if (!compatible) {
      return 'L\'extension ne correspond pas au contenu du fichier';
    }
    return null;
  }
}
