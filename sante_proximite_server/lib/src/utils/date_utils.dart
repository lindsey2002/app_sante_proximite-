class AppDateUtils {
  // verifie si deux dates correspondent au meme jour
  static bool isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  // verifie si une date est aujourd'hui
  static bool isToday(DateTime date) {
    return isSameDay(date, DateTime.now());
  }

  // retourne le debut et la fin de la journee
  static DateTime startDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime endDay(DateTime date) {
    return DateTime(
      date.year,
      date.month,
      date.day,
      23,
      59,
      59,
      999,
    );
  }

  // verifie si une periode est valide ou est deja passee
  static bool isValidPeriod(DateTime start, DateTime end) {
    return end.isAfter(start);
  }

  static bool isPeriodPast(DateTime start, DateTime end) {
    return end.isBefore(DateTime.now());
  }

  // verifie si deux periodes se chvauchent
  static bool periodOverlap(
    DateTime start1,
    DateTime end1,
    DateTime start2,
    DateTime end2,
  ) {
    return start1.isBefore(end2) && start2.isBefore(end1);
  }

  // difference de jours entre deux dates
  static int daysBetween(DateTime first, DateTime second) {
    final firstDay = DateTime(first.year, first.month, first.day);
    final secondDay = DateTime(second.year, second.month, second.day);

    return secondDay.difference(firstDay).inDays;
  }
}
