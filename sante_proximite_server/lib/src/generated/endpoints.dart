/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod/serverpod.dart' as _i1;
import '../auth/email_idp_endpoint.dart' as _i2;
import '../auth/jwt_refresh_endpoint.dart' as _i3;
import '../endpoints/fermeture_endpoint.dart' as _i4;
import '../endpoints/rendez_vous_endpoint.dart' as _i5;
import '../endpoints/structure_de_sante_endpoint.dart' as _i6;
import '../endpoints/user_endpoint.dart' as _i7;
import '../greetings/greeting_endpoint.dart' as _i8;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i9;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i10;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'emailIdp': _i2.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _i3.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'fermeture': _i4.FermetureEndpoint()
        ..initialize(
          server,
          'fermeture',
          null,
        ),
      'rendezVous': _i5.RendezVousEndpoint()
        ..initialize(
          server,
          'rendezVous',
          null,
        ),
      'structureDeSante': _i6.StructureDeSanteEndpoint()
        ..initialize(
          server,
          'structureDeSante',
          null,
        ),
      'user': _i7.UserEndpoint()
        ..initialize(
          server,
          'user',
          null,
        ),
      'greeting': _i8.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _i1.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _i1.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _i1.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _i1.ParameterDescription(
              name: 'accountRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _i1.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _i1.ParameterDescription(
              name: 'registrationToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _i1.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _i1.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _i1.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _i1.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _i1.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _i1.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _i1.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _i1.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['jwtRefresh'] as _i3.JwtRefreshEndpoint)
                  .refreshAccessToken(
                    session,
                    refreshToken: params['refreshToken'],
                  ),
        ),
      },
    );
    connectors['fermeture'] = _i1.EndpointConnector(
      name: 'fermeture',
      endpoint: endpoints['fermeture']!,
      methodConnectors: {
        'creerFermeture': _i1.MethodConnector(
          name: 'creerFermeture',
          params: {
            'titre': _i1.ParameterDescription(
              name: 'titre',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'dateDebut': _i1.ParameterDescription(
              name: 'dateDebut',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'dateFin': _i1.ParameterDescription(
              name: 'dateFin',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'motif': _i1.ParameterDescription(
              name: 'motif',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'hopitalId': _i1.ParameterDescription(
              name: 'hopitalId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'pharmacieId': _i1.ParameterDescription(
              name: 'pharmacieId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['fermeture'] as _i4.FermetureEndpoint)
                  .creerFermeture(
                    session,
                    titre: params['titre'],
                    description: params['description'],
                    dateDebut: params['dateDebut'],
                    dateFin: params['dateFin'],
                    motif: params['motif'],
                    hopitalId: params['hopitalId'],
                    pharmacieId: params['pharmacieId'],
                  ),
        ),
        'getFermetureById': _i1.MethodConnector(
          name: 'getFermetureById',
          params: {
            'fermetureId': _i1.ParameterDescription(
              name: 'fermetureId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['fermeture'] as _i4.FermetureEndpoint)
                  .getFermetureById(
                    session,
                    params['fermetureId'],
                  ),
        ),
        'getFermeturesByStructure': _i1.MethodConnector(
          name: 'getFermeturesByStructure',
          params: {
            'hopitalId': _i1.ParameterDescription(
              name: 'hopitalId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'pharmacieId': _i1.ParameterDescription(
              name: 'pharmacieId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['fermeture'] as _i4.FermetureEndpoint)
                  .getFermeturesByStructure(
                    session,
                    hopitalId: params['hopitalId'],
                    pharmacieId: params['pharmacieId'],
                  ),
        ),
        'modifierFermeture': _i1.MethodConnector(
          name: 'modifierFermeture',
          params: {
            'fermetureId': _i1.ParameterDescription(
              name: 'fermetureId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'titre': _i1.ParameterDescription(
              name: 'titre',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'dateDebut': _i1.ParameterDescription(
              name: 'dateDebut',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'dateFin': _i1.ParameterDescription(
              name: 'dateFin',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'motif': _i1.ParameterDescription(
              name: 'motif',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['fermeture'] as _i4.FermetureEndpoint)
                  .modifierFermeture(
                    session,
                    fermetureId: params['fermetureId'],
                    titre: params['titre'],
                    description: params['description'],
                    dateDebut: params['dateDebut'],
                    dateFin: params['dateFin'],
                    motif: params['motif'],
                  ),
        ),
        'supprimerFermeture': _i1.MethodConnector(
          name: 'supprimerFermeture',
          params: {
            'fermetureId': _i1.ParameterDescription(
              name: 'fermetureId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['fermeture'] as _i4.FermetureEndpoint)
                  .supprimerFermeture(
                    session,
                    params['fermetureId'],
                  ),
        ),
      },
    );
    connectors['rendezVous'] = _i1.EndpointConnector(
      name: 'rendezVous',
      endpoint: endpoints['rendezVous']!,
      methodConnectors: {
        'creerRendezVous': _i1.MethodConnector(
          name: 'creerRendezVous',
          params: {
            'dateHeure': _i1.ParameterDescription(
              name: 'dateHeure',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'profilPatientId': _i1.ParameterDescription(
              name: 'profilPatientId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'hopitalId': _i1.ParameterDescription(
              name: 'hopitalId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'motif': _i1.ParameterDescription(
              name: 'motif',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rendezVous'] as _i5.RendezVousEndpoint)
                  .creerRendezVous(
                    session,
                    dateHeure: params['dateHeure'],
                    profilPatientId: params['profilPatientId'],
                    hopitalId: params['hopitalId'],
                    motif: params['motif'],
                  ),
        ),
      },
    );
    connectors['structureDeSante'] = _i1.EndpointConnector(
      name: 'structureDeSante',
      endpoint: endpoints['structureDeSante']!,
      methodConnectors: {
        'getHopitalById': _i1.MethodConnector(
          name: 'getHopitalById',
          params: {
            'hopitalId': _i1.ParameterDescription(
              name: 'hopitalId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .getHopitalById(
                        session,
                        params['hopitalId'],
                      ),
        ),
        'getPharmacieById': _i1.MethodConnector(
          name: 'getPharmacieById',
          params: {
            'pharmacieId': _i1.ParameterDescription(
              name: 'pharmacieId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .getPharmacieById(
                        session,
                        params['pharmacieId'],
                      ),
        ),
        'getHopitauxActifs': _i1.MethodConnector(
          name: 'getHopitauxActifs',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .getHopitauxActifs(session),
        ),
        'getPharmaciesActives': _i1.MethodConnector(
          name: 'getPharmaciesActives',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .getPharmaciesActives(session),
        ),
        'modifierHopital': _i1.MethodConnector(
          name: 'modifierHopital',
          params: {
            'hopitalId': _i1.ParameterDescription(
              name: 'hopitalId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'nomEtablissement': _i1.ParameterDescription(
              name: 'nomEtablissement',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'adresse': _i1.ParameterDescription(
              name: 'adresse',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'latitude': _i1.ParameterDescription(
              name: 'latitude',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'longitude': _i1.ParameterDescription(
              name: 'longitude',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'telephone': _i1.ParameterDescription(
              name: 'telephone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'urgences24h': _i1.ParameterDescription(
              name: 'urgences24h',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
            'capaciteLits': _i1.ParameterDescription(
              name: 'capaciteLits',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'specialites': _i1.ParameterDescription(
              name: 'specialites',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'typeHopital': _i1.ParameterDescription(
              name: 'typeHopital',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .modifierHopital(
                        session,
                        hopitalId: params['hopitalId'],
                        nomEtablissement: params['nomEtablissement'],
                        adresse: params['adresse'],
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                        telephone: params['telephone'],
                        email: params['email'],
                        urgences24h: params['urgences24h'],
                        capaciteLits: params['capaciteLits'],
                        specialites: params['specialites'],
                        description: params['description'],
                        typeHopital: params['typeHopital'],
                      ),
        ),
        'modifierPharmacie': _i1.MethodConnector(
          name: 'modifierPharmacie',
          params: {
            'pharmacieId': _i1.ParameterDescription(
              name: 'pharmacieId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'nomEtablissement': _i1.ParameterDescription(
              name: 'nomEtablissement',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'adresse': _i1.ParameterDescription(
              name: 'adresse',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'latitude': _i1.ParameterDescription(
              name: 'latitude',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'longitude': _i1.ParameterDescription(
              name: 'longitude',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'telephone': _i1.ParameterDescription(
              name: 'telephone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'pharmacieDeGarde': _i1.ParameterDescription(
              name: 'pharmacieDeGarde',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
            'statutOuverture': _i1.ParameterDescription(
              name: 'statutOuverture',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
            'numeroLicence': _i1.ParameterDescription(
              name: 'numeroLicence',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .modifierPharmacie(
                        session,
                        pharmacieId: params['pharmacieId'],
                        nomEtablissement: params['nomEtablissement'],
                        adresse: params['adresse'],
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                        telephone: params['telephone'],
                        email: params['email'],
                        pharmacieDeGarde: params['pharmacieDeGarde'],
                        statutOuverture: params['statutOuverture'],
                        numeroLicence: params['numeroLicence'],
                      ),
        ),
        'creerHopital': _i1.MethodConnector(
          name: 'creerHopital',
          params: {
            'hopitalId': _i1.ParameterDescription(
              name: 'hopitalId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'nomEtablissement': _i1.ParameterDescription(
              name: 'nomEtablissement',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'adresse': _i1.ParameterDescription(
              name: 'adresse',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'latitude': _i1.ParameterDescription(
              name: 'latitude',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'longitude': _i1.ParameterDescription(
              name: 'longitude',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'telephone': _i1.ParameterDescription(
              name: 'telephone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'urgences24h': _i1.ParameterDescription(
              name: 'urgences24h',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
            'capaciteLits': _i1.ParameterDescription(
              name: 'capaciteLits',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'specialites': _i1.ParameterDescription(
              name: 'specialites',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'typeHopital': _i1.ParameterDescription(
              name: 'typeHopital',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .creerHopital(
                        session,
                        hopitalId: params['hopitalId'],
                        nomEtablissement: params['nomEtablissement'],
                        adresse: params['adresse'],
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                        telephone: params['telephone'],
                        email: params['email'],
                        urgences24h: params['urgences24h'],
                        capaciteLits: params['capaciteLits'],
                        specialites: params['specialites'],
                        description: params['description'],
                        typeHopital: params['typeHopital'],
                      ),
        ),
        'creerPharmacie': _i1.MethodConnector(
          name: 'creerPharmacie',
          params: {
            'nomEtablissement': _i1.ParameterDescription(
              name: 'nomEtablissement',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'adresse': _i1.ParameterDescription(
              name: 'adresse',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'latitude': _i1.ParameterDescription(
              name: 'latitude',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'longitude': _i1.ParameterDescription(
              name: 'longitude',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'telephone': _i1.ParameterDescription(
              name: 'telephone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'pharmacieDeGarde': _i1.ParameterDescription(
              name: 'pharmacieDeGarde',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
            'statutOuverture': _i1.ParameterDescription(
              name: 'statutOuverture',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
            'numeroLicence': _i1.ParameterDescription(
              name: 'numeroLicence',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .creerPharmacie(
                        session,
                        nomEtablissement: params['nomEtablissement'],
                        adresse: params['adresse'],
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                        telephone: params['telephone'],
                        email: params['email'],
                        pharmacieDeGarde: params['pharmacieDeGarde'],
                        statutOuverture: params['statutOuverture'],
                        numeroLicence: params['numeroLicence'],
                      ),
        ),
        'desactiverHopital': _i1.MethodConnector(
          name: 'desactiverHopital',
          params: {
            'hopitalId': _i1.ParameterDescription(
              name: 'hopitalId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .desactiverHopital(
                        session,
                        params['hopitalId'],
                      ),
        ),
        'desactiverPharmacie': _i1.MethodConnector(
          name: 'desactiverPharmacie',
          params: {
            'pharmacieId': _i1.ParameterDescription(
              name: 'pharmacieId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['structureDeSante']
                          as _i6.StructureDeSanteEndpoint)
                      .desactiverPharmacie(
                        session,
                        params['pharmacieId'],
                      ),
        ),
      },
    );
    connectors['user'] = _i1.EndpointConnector(
      name: 'user',
      endpoint: endpoints['user']!,
      methodConnectors: {
        'createProfil': _i1.MethodConnector(
          name: 'createProfil',
          params: {
            'nomUtilisateur': _i1.ParameterDescription(
              name: 'nomUtilisateur',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'prenomUtilisateur': _i1.ParameterDescription(
              name: 'prenomUtilisateur',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'telephone': _i1.ParameterDescription(
              name: 'telephone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _i7.UserEndpoint).createProfil(
                session,
                nomUtilisateur: params['nomUtilisateur'],
                prenomUtilisateur: params['prenomUtilisateur'],
                telephone: params['telephone'],
              ),
        ),
        'getMyProfile': _i1.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _i7.UserEndpoint).getMyProfile(session),
        ),
        'updateMyProfile': _i1.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'nomUtilisateur': _i1.ParameterDescription(
              name: 'nomUtilisateur',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'prenomUtilisateur': _i1.ParameterDescription(
              name: 'prenomUtilisateur',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'telephone': _i1.ParameterDescription(
              name: 'telephone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _i7.UserEndpoint).updateMyProfile(
                    session,
                    nomUtilisateur: params['nomUtilisateur'],
                    prenomUtilisateur: params['prenomUtilisateur'],
                    telephone: params['telephone'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['greeting'] as _i8.GreetingEndpoint).hello(
                session,
                params['name'],
              ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i9.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i10.Endpoints()
      ..initializeEndpoints(server);
  }
}
