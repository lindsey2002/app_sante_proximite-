import 'package:serverpod/serverpod.dart';
import 'app_scopes.dart';

// ensemble de permissions attribues selon la categorie du compte
class RoleScopes {
  //differents scopes permissions

  // *** patient ***
  static final Set<Scope> patient = {
    AppScopes.profileRead,
    AppScopes.profileUpdate,
    AppScopes.appointmentRead,
  };

  static final Set<Scope> soignant = {
    AppScopes.profileRead,
    AppScopes.profileUpdate,
    AppScopes.appointmentRead,
    AppScopes.appointmentManage,
    AppScopes.consultationValidate,
    AppScopes.patientRead,
    AppScopes.structureRead,
  };

  static final Set<Scope> pharmacien = {
    AppScopes.profileRead,
    AppScopes.profileUpdate,
    AppScopes.prescriptionRead,
    AppScopes.prescriptionProcess,
    AppScopes.dutyManage,
    AppScopes.catalogManage,
    AppScopes.structureRead,
  };

  static final Set<Scope> responsable = {
    AppScopes.profileRead,
    AppScopes.profileUpdate,
    AppScopes.appointmentRead,
    AppScopes.structureRead,
    AppScopes.staffCreate,
    AppScopes.staffRead,
    AppScopes.staffUpdate,
    AppScopes.staffRevoke,
    AppScopes.structureManage,
    AppScopes.scheduleManage,
  };

  // version1 provisoire : a completer selon le document
  static final Set<Scope> adminGlobal = {
    AppScopes.profileRead,
    AppScopes.profileUpdate,
    AppScopes.accountManage,
    AppScopes.structureRead,
    AppScopes.structureManage,
  };
}
