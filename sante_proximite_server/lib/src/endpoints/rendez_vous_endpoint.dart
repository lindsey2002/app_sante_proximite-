import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../auth/permission_guard.dart';
import '../auth/app_scopes.dart';
import '../utils/app_exceptions.dart';

class RendezVousEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<RendezVous> creerRendezVous(
    Session session, {
    required DateTime dateHeure,
    int? profilPatientId,
    int? hopitalId,
    String? motif,
  }) async {
    // 1. Verification des autorisations
    PermissionGuard.requireScope(
      session,
      AppScopes.appointmentCreate,
    );

    // 2. Recuperation du compte connecte
    final authUserId = session.authenticated!.userIdentifier;

    final user = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(UuidValue.fromString(authUserId)),
    );

    if (user == null) {
      throw NotFoundException("Utilisateur introuvable.");
    }

    // 3. Recuperation des profils patients
    final profilsPatients = await ProfilPatient.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
    );

    if (profilsPatients.isEmpty) {
      throw NotFoundException(
        "Aucun profil patient associe a cet utilisateur.",
      );
    }

    final patientIds = profilsPatients.map((p) => p.id!).toSet();
    final patientCibleId = profilPatientId ?? profilsPatients.first.id!;

    if (!patientIds.contains(patientCibleId)) {
      throw AuthorizationException(
        "Ce profil patient ne vous appartient pas.",
      );
    }

    final now = DateTime.now().toUtc();
    final dateHeureUtc = dateHeure.toUtc();

    // 4. Validation du delai minimum
    if (dateHeure.isBefore(now.add(const Duration(minutes: 90)))) {
      throw ValidateException(
        "Un rendez-vous doit etre reserve au moins 1h30 a l'avance.",
      );
    }

    // 5. Verification de l'hopital
    if (hopitalId == null) {
      throw ValidateException(
        "Veuillez selectionner un hopital.",
      );
    }

    final hopital = await Hopital.db.findById(
      session,
      hopitalId,
    );

    if (hopital == null) {
      throw NotFoundException("Hopital introuvable.");
    }

    // 6. Verification des rendez-vous simultanes
    /* final rdvSimultane = await RendezVous.db.findFirstRow(
      session,
      where: (t) =>
          t.profilPatientId.equals(patientCibleId) &
          t.status.notEquals('annule') &
          t.dateHeure.equals(dateHeure),
    );

    if (rdvSimultane != null) {
      throw ValidateException(
        "Vous avez deja un rendez-vous prevu a cette heure.",
      );
    }
 */
    // 7. Limite de 3 rendez-vous sur 24 heures
    final fin24h = dateHeureUtc.add(
      const Duration(hours: 24),
    );

    if (dateHeureUtc.isBefore(
      now.add(const Duration(minutes: 90)),
    )) {
      throw ValidateException(
        "Un rendez-vous doit etre reserve 1h30 a l'avance",
      );
    }

    if (motif != null && motif.trim().length > 500) {
      throw ValidateException("Le motif ne peut pas depasser 500 caracteres");
    }

    // 9. Creation du rendez-vous en attente d'attribution
    final nouveauRdv = RendezVous(
      titre: 'Rendez-vous medical',
      description: motif ?? 'Demande de rendez-vous medical',
      dateDebut: dateHeureUtc,
      dateFin: dateHeureUtc.add(const Duration(minutes: 60)),
      typeEvenement: 'RENDEZ_VOUS',

      dateHeure: dateHeureUtc,
      status: 'en_attente',
      motif: motif,
      profilPatientId: patientCibleId,
      hopitalId: hopitalId,
      personnelSoignantId: null,
    );

    return await session.db.transaction((transaction) async {
      final rdvOccupe = await RendezVous.db.findFirstRow(
        session,
        where: (t) =>
            t.hopitalId.equals(hopitalId) &
            t.dateHeure.equals(dateHeureUtc) &
            t.status.notEquals('annule'),
        transaction: transaction,
      );

      if (rdvOccupe != null) {
        throw ValidateException("Ce creneau est deja reserve");
      }

      final rdv24hCount = await RendezVous.db.count(
        session,
        where: (t) =>
            t.profilPatientId.equals(patientCibleId) &
            t.status.notEquals('annule') &
            (t.dateHeure >= dateHeureUtc) &
            (t.dateHeure < fin24h),
        transaction: transaction,
      );

      if (rdv24hCount >= 3) {
        throw ValidateException(
          "Vous avez atteint la limite de 3 rendez-vous sur 24 heures.",
        );
      }

      // 8. Limite de 5 rendez-vous sur 7 jours
      final ilYa7jours = dateHeureUtc.add(
        const Duration(days: 7),
      );

      final rdv7JoursCount = await RendezVous.db.count(
        session,
        where: (t) =>
            t.profilPatientId.equals(patientCibleId) &
            t.status.notEquals('annule') &
            (t.dateHeure >= dateHeureUtc) &
            (t.dateHeure < ilYa7jours),
        transaction: transaction,
      );

      if (rdv7JoursCount >= 5) {
        throw ValidateException(
          "Vous avez atteint la limite de 5 rendez-vous sur 7 jours.",
        );
      }

      return await RendezVous.db.insertRow(
        session,
        nouveauRdv,
        transaction: transaction,
      );
    });
  }
}
