import 'package:serverpod/serverpod.dart';

// registre centralise des permissions
class AppScopes extends Scope {
  const AppScopes(super.name);

  // profil utilisateur
  static const profileRead = AppScopes('profile.read');
  static const profileUpdate = AppScopes('profile.update');
  static final Set<Scope> patient = {
    AppScopes.profileRead,
    AppScopes.profileUpdate,
    AppScopes.appointmentRead,
    AppScopes.appointmentCreate,
  };

  static const appointmentRead = AppScopes('appointment.read');
  static const appointmentManage = AppScopes('appointment.manage');
  static const appointmentCreate = AppScopes('appointment.create');

  static const consultationValidate = AppScopes('consultation.validate');
  static const patientRead = AppScopes('patient.read');

  static const prescriptionRead = AppScopes('prescription.read');
  static const prescriptionProcess = AppScopes('prescription.process');

  static const dutyManage = AppScopes('duty.manage');
  static const catalogManage = AppScopes('catalog.manage');

  static const structureManage = AppScopes('structure.manage');
  static const structureRead = AppScopes('structure.read');

  static const staffCreate = AppScopes('staff.create');
  static const staffRead = AppScopes('staff.read');
  static const staffUpdate = AppScopes('staff.update');
  static const staffRevoke = AppScopes('staff.revoke');

  static const scheduleManage = AppScopes('schedule.manage');
  static const accountManage = AppScopes('account.manage');
}
