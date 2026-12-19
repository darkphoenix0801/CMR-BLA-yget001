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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:yget001_server/src/generated/enums/attribution_preference.dart'
    as _ioty559u;
import 'package:yget001_server/src/generated/enums/condition_status.dart'
    as _izk442c9;
import 'package:yget001_server/src/generated/enums/damage_category.dart'
    as _i89eey9t;
import 'package:yget001_server/src/generated/enums/damage_report_status.dart'
    as _ir804b0t;
import 'package:yget001_server/src/generated/enums/moderation_status.dart'
    as _if1slg2b;
import 'package:yget001_server/src/generated/enums/prevention_category.dart'
    as _ici51avb;
import 'package:yget001_server/src/generated/enums/prevention_priority.dart'
    as _izxepfzi;
import 'package:yget001_server/src/generated/enums/prevention_status.dart'
    as _io8cdsfi;
import 'package:yget001_server/src/generated/enums/review_state.dart'
    as _ird75u93;
import 'package:yget001_server/src/generated/enums/story_category.dart'
    as _ihj4tsv1;
import 'package:yget001_server/src/generated/enums/target_entity_type.dart'
    as _iw4mejyw;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/authority_endpoint.dart' as _ivr1l1fj;
import '../endpoints/collection_endpoint.dart' as _iolttr7o;
import '../endpoints/condition_endpoint.dart' as _ijjqg2ax;
import '../endpoints/emergency_endpoint.dart' as _iu421wgl;
import '../endpoints/guide_endpoint.dart' as _ijfwkoej;
import '../endpoints/health_endpoint.dart' as _ica9y4w0;
import '../endpoints/journey_endpoint.dart' as _iks3ljmx;
import '../endpoints/map_endpoint.dart' as _iubf31b4;
import '../endpoints/memory_endpoint.dart' as _i0ojblse;
import '../endpoints/pin_endpoint.dart' as _imyft2qv;
import '../endpoints/place_endpoint.dart' as _ilyqdzjc;
import '../endpoints/report_endpoint.dart' as _i90z2r7i;
import '../endpoints/story_endpoint.dart' as _iiu4mi32;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'authority': _ivr1l1fj.AuthorityEndpoint()
        ..initialize(
          server,
          'authority',
          null,
        ),
      'collection': _iolttr7o.CollectionEndpoint()
        ..initialize(
          server,
          'collection',
          null,
        ),
      'condition': _ijjqg2ax.ConditionEndpoint()
        ..initialize(
          server,
          'condition',
          null,
        ),
      'emergency': _iu421wgl.EmergencyEndpoint()
        ..initialize(
          server,
          'emergency',
          null,
        ),
      'guide': _ijfwkoej.GuideEndpoint()
        ..initialize(
          server,
          'guide',
          null,
        ),
      'health': _ica9y4w0.HealthEndpoint()
        ..initialize(
          server,
          'health',
          null,
        ),
      'journey': _iks3ljmx.JourneyEndpoint()
        ..initialize(
          server,
          'journey',
          null,
        ),
      'map': _iubf31b4.MapEndpoint()
        ..initialize(
          server,
          'map',
          null,
        ),
      'memory': _i0ojblse.MemoryEndpoint()
        ..initialize(
          server,
          'memory',
          null,
        ),
      'pin': _imyft2qv.PinEndpoint()
        ..initialize(
          server,
          'pin',
          null,
        ),
      'place': _ilyqdzjc.PlaceEndpoint()
        ..initialize(
          server,
          'place',
          null,
        ),
      'report': _i90z2r7i.ReportEndpoint()
        ..initialize(
          server,
          'report',
          null,
        ),
      'story': _iiu4mi32.StoryEndpoint()
        ..initialize(
          server,
          'story',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['authority'] = _is.EndpointConnector(
      name: 'authority',
      endpoint: endpoints['authority']!,
      methodConnectors: {
        'getAuthorityDashboard': _is.MethodConnector(
          name: 'getAuthorityDashboard',
          params: {
            'selectedPlaceId': _is.ParameterDescription(
              name: 'selectedPlaceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .getAuthorityDashboard(
                    session,
                    selectedPlaceId: params['selectedPlaceId'],
                  ),
        ),
        'listReports': _is.MethodConnector(
          name: 'listReports',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ir804b0t.DamageReportStatus?>(),
              nullable: true,
            ),
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .listReports(
                    session,
                    status: params['status'],
                    placeId: params['placeId'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'updateReportStatus': _is.MethodConnector(
          name: 'updateReportStatus',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newStatus': _is.ParameterDescription(
              name: 'newStatus',
              type: _is.getType<_ir804b0t.DamageReportStatus>(),
              nullable: false,
            ),
            'officialNote': _is.ParameterDescription(
              name: 'officialNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .updateReportStatus(
                    session,
                    reportId: params['reportId'],
                    newStatus: params['newStatus'],
                    officialNote: params['officialNote'],
                  ),
        ),
        'upsertConditionRecord': _is.MethodConnector(
          name: 'upsertConditionRecord',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_izk442c9.ConditionStatus>(),
              nullable: false,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sourceName': _is.ParameterDescription(
              name: 'sourceName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sourceUrl': _is.ParameterDescription(
              name: 'sourceUrl',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'assessedDate': _is.ParameterDescription(
              name: 'assessedDate',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'assessedBy': _is.ParameterDescription(
              name: 'assessedBy',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .upsertConditionRecord(
                    session,
                    placeId: params['placeId'],
                    status: params['status'],
                    summary: params['summary'],
                    sourceName: params['sourceName'],
                    sourceUrl: params['sourceUrl'],
                    assessedDate: params['assessedDate'],
                    assessedBy: params['assessedBy'],
                  ),
        ),
        'upsertPreventionMeasure': _is.MethodConnector(
          name: 'upsertPreventionMeasure',
          params: {
            'measureId': _is.ParameterDescription(
              name: 'measureId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ici51avb.PreventionCategory>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'priority': _is.ParameterDescription(
              name: 'priority',
              type: _is.getType<_izxepfzi.PreventionPriority>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_io8cdsfi.PreventionStatus>(),
              nullable: false,
            ),
            'responsibleDepartment': _is.ParameterDescription(
              name: 'responsibleDepartment',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sourceName': _is.ParameterDescription(
              name: 'sourceName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sourceUrl': _is.ParameterDescription(
              name: 'sourceUrl',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'reviewState': _is.ParameterDescription(
              name: 'reviewState',
              type: _is.getType<_ird75u93.ReviewState>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .upsertPreventionMeasure(
                    session,
                    measureId: params['measureId'],
                    placeId: params['placeId'],
                    category: params['category'],
                    title: params['title'],
                    description: params['description'],
                    priority: params['priority'],
                    status: params['status'],
                    responsibleDepartment: params['responsibleDepartment'],
                    sourceName: params['sourceName'],
                    sourceUrl: params['sourceUrl'],
                    reviewState: params['reviewState'],
                  ),
        ),
        'exportPlaceSummary': _is.MethodConnector(
          name: 'exportPlaceSummary',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .exportPlaceSummary(
                    session,
                    params['placeId'],
                  ),
        ),
        'getAuditLog': _is.MethodConnector(
          name: 'getAuditLog',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .getAuditLog(
                    session,
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'listModerationQueue': _is.MethodConnector(
          name: 'listModerationQueue',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .listModerationQueue(session),
        ),
        'moderateMemory': _is.MethodConnector(
          name: 'moderateMemory',
          params: {
            'memoryId': _is.ParameterDescription(
              name: 'memoryId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newStatus': _is.ParameterDescription(
              name: 'newStatus',
              type: _is.getType<_if1slg2b.ModerationStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .moderateMemory(
                    session,
                    memoryId: params['memoryId'],
                    newStatus: params['newStatus'],
                  ),
        ),
        'moderatePin': _is.MethodConnector(
          name: 'moderatePin',
          params: {
            'pinId': _is.ParameterDescription(
              name: 'pinId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newStatus': _is.ParameterDescription(
              name: 'newStatus',
              type: _is.getType<_if1slg2b.ModerationStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authority'] as _ivr1l1fj.AuthorityEndpoint)
                  .moderatePin(
                    session,
                    pinId: params['pinId'],
                    newStatus: params['newStatus'],
                  ),
        ),
      },
    );
    connectors['collection'] = _is.EndpointConnector(
      name: 'collection',
      endpoint: endpoints['collection']!,
      methodConnectors: {
        'getMyCollections': _is.MethodConnector(
          name: 'getMyCollections',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _iolttr7o.CollectionEndpoint)
                      .getMyCollections(session),
        ),
        'createCollection': _is.MethodConnector(
          name: 'createCollection',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _iolttr7o.CollectionEndpoint)
                      .createCollection(
                        session,
                        name: params['name'],
                        description: params['description'],
                      ),
        ),
        'getMySaved': _is.MethodConnector(
          name: 'getMySaved',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _iolttr7o.CollectionEndpoint)
                      .getMySaved(session),
        ),
        'saveDiscovery': _is.MethodConnector(
          name: 'saveDiscovery',
          params: {
            'targetType': _is.ParameterDescription(
              name: 'targetType',
              type: _is.getType<_iw4mejyw.TargetEntityType>(),
              nullable: false,
            ),
            'targetId': _is.ParameterDescription(
              name: 'targetId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'collectionId': _is.ParameterDescription(
              name: 'collectionId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _iolttr7o.CollectionEndpoint)
                      .saveDiscovery(
                        session,
                        targetType: params['targetType'],
                        targetId: params['targetId'],
                        collectionId: params['collectionId'],
                        note: params['note'],
                      ),
        ),
        'removeSavedDiscovery': _is.MethodConnector(
          name: 'removeSavedDiscovery',
          params: {
            'savedId': _is.ParameterDescription(
              name: 'savedId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _iolttr7o.CollectionEndpoint)
                      .removeSavedDiscovery(
                        session,
                        params['savedId'],
                      ),
        ),
        'getMyProfileSummary': _is.MethodConnector(
          name: 'getMyProfileSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _iolttr7o.CollectionEndpoint)
                      .getMyProfileSummary(session),
        ),
        'deleteMyAccountData': _is.MethodConnector(
          name: 'deleteMyAccountData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _iolttr7o.CollectionEndpoint)
                      .deleteMyAccountData(session),
        ),
      },
    );
    connectors['condition'] = _is.EndpointConnector(
      name: 'condition',
      endpoint: endpoints['condition']!,
      methodConnectors: {
        'getConditionRecord': _is.MethodConnector(
          name: 'getConditionRecord',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['condition'] as _ijjqg2ax.ConditionEndpoint)
                  .getConditionRecord(
                    session,
                    params['placeId'],
                  ),
        ),
        'listConditionHistory': _is.MethodConnector(
          name: 'listConditionHistory',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['condition'] as _ijjqg2ax.ConditionEndpoint)
                  .listConditionHistory(
                    session,
                    params['placeId'],
                  ),
        ),
        'getPreventionMeasures': _is.MethodConnector(
          name: 'getPreventionMeasures',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['condition'] as _ijjqg2ax.ConditionEndpoint)
                  .getPreventionMeasures(
                    session,
                    params['placeId'],
                  ),
        ),
        'getVisitorAdvisories': _is.MethodConnector(
          name: 'getVisitorAdvisories',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['condition'] as _ijjqg2ax.ConditionEndpoint)
                  .getVisitorAdvisories(
                    session,
                    params['placeId'],
                  ),
        ),
      },
    );
    connectors['emergency'] = _is.EndpointConnector(
      name: 'emergency',
      endpoint: endpoints['emergency']!,
      methodConnectors: {
        'getNearbyEmergencyServices': _is.MethodConnector(
          name: 'getNearbyEmergencyServices',
          params: {
            'lat': _is.ParameterDescription(
              name: 'lat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'lng': _is.ParameterDescription(
              name: 'lng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'radiusMeters': _is.ParameterDescription(
              name: 'radiusMeters',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'types': _is.ParameterDescription(
              name: 'types',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emergency'] as _iu421wgl.EmergencyEndpoint)
                  .getNearbyEmergencyServices(
                    session,
                    lat: params['lat'],
                    lng: params['lng'],
                    radiusMeters: params['radiusMeters'],
                    types: params['types'],
                  ),
        ),
        'getEmergencyNumbers': _is.MethodConnector(
          name: 'getEmergencyNumbers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emergency'] as _iu421wgl.EmergencyEndpoint)
                  .getEmergencyNumbers(session),
        ),
      },
    );
    connectors['guide'] = _is.EndpointConnector(
      name: 'guide',
      endpoint: endpoints['guide']!,
      methodConnectors: {
        'getSuggestedQuestions': _is.MethodConnector(
          name: 'getSuggestedQuestions',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guide'] as _ijfwkoej.GuideEndpoint)
                  .getSuggestedQuestions(
                    session,
                    params['placeId'],
                  ),
        ),
        'askGuide': _is.MethodConnector(
          name: 'askGuide',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'question': _is.ParameterDescription(
              name: 'question',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guide'] as _ijfwkoej.GuideEndpoint).askGuide(
                    session,
                    placeId: params['placeId'],
                    question: params['question'],
                    language: params['language'],
                  ),
        ),
        'explainStory': _is.MethodConnector(
          name: 'explainStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guide'] as _ijfwkoej.GuideEndpoint).explainStory(
                    session,
                    storyId: params['storyId'],
                    language: params['language'],
                  ),
        ),
        'planWalk': _is.MethodConnector(
          name: 'planWalk',
          params: {
            'minutesAvailable': _is.ParameterDescription(
              name: 'minutesAvailable',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'interests': _is.ParameterDescription(
              name: 'interests',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'lat': _is.ParameterDescription(
              name: 'lat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'lng': _is.ParameterDescription(
              name: 'lng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'saveAsDraft': _is.ParameterDescription(
              name: 'saveAsDraft',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guide'] as _ijfwkoej.GuideEndpoint).planWalk(
                    session,
                    minutesAvailable: params['minutesAvailable'],
                    interests: params['interests'],
                    lat: params['lat'],
                    lng: params['lng'],
                    saveAsDraft: params['saveAsDraft'],
                  ),
        ),
        'submitFeedback': _is.MethodConnector(
          name: 'submitFeedback',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'question': _is.ParameterDescription(
              name: 'question',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'answerSnippet': _is.ParameterDescription(
              name: 'answerSnippet',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'citedIds': _is.ParameterDescription(
              name: 'citedIds',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'isHelpful': _is.ParameterDescription(
              name: 'isHelpful',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'modelVersion': _is.ParameterDescription(
              name: 'modelVersion',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guide'] as _ijfwkoej.GuideEndpoint)
                  .submitFeedback(
                    session,
                    placeId: params['placeId'],
                    question: params['question'],
                    answerSnippet: params['answerSnippet'],
                    citedIds: params['citedIds'],
                    isHelpful: params['isHelpful'],
                    modelVersion: params['modelVersion'],
                  ),
        ),
      },
    );
    connectors['health'] = _is.EndpointConnector(
      name: 'health',
      endpoint: endpoints['health']!,
      methodConnectors: {
        'ping': _is.MethodConnector(
          name: 'ping',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['health'] as _ica9y4w0.HealthEndpoint).ping(
                session,
              ),
        ),
      },
    );
    connectors['journey'] = _is.EndpointConnector(
      name: 'journey',
      endpoint: endpoints['journey']!,
      methodConnectors: {
        'listJourneys': _is.MethodConnector(
          name: 'listJourneys',
          params: {
            'includeDrafts': _is.ParameterDescription(
              name: 'includeDrafts',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['journey'] as _iks3ljmx.JourneyEndpoint)
                  .listJourneys(
                    session,
                    includeDrafts: params['includeDrafts'],
                  ),
        ),
        'getJourneyDetail': _is.MethodConnector(
          name: 'getJourneyDetail',
          params: {
            'journeyId': _is.ParameterDescription(
              name: 'journeyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'lat': _is.ParameterDescription(
              name: 'lat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'lng': _is.ParameterDescription(
              name: 'lng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['journey'] as _iks3ljmx.JourneyEndpoint)
                  .getJourneyDetail(
                    session,
                    params['journeyId'],
                    lat: params['lat'],
                    lng: params['lng'],
                  ),
        ),
        'updateJourneyProgress': _is.MethodConnector(
          name: 'updateJourneyProgress',
          params: {
            'journeyId': _is.ParameterDescription(
              name: 'journeyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'completedStopId': _is.ParameterDescription(
              name: 'completedStopId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'currentStopOrder': _is.ParameterDescription(
              name: 'currentStopOrder',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'isPaused': _is.ParameterDescription(
              name: 'isPaused',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['journey'] as _iks3ljmx.JourneyEndpoint)
                  .updateJourneyProgress(
                    session,
                    journeyId: params['journeyId'],
                    completedStopId: params['completedStopId'],
                    currentStopOrder: params['currentStopOrder'],
                    isPaused: params['isPaused'],
                  ),
        ),
      },
    );
    connectors['map'] = _is.EndpointConnector(
      name: 'map',
      endpoint: endpoints['map']!,
      methodConnectors: {
        'getMapMarkers': _is.MethodConnector(
          name: 'getMapMarkers',
          params: {
            'minLat': _is.ParameterDescription(
              name: 'minLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'maxLat': _is.ParameterDescription(
              name: 'maxLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'minLng': _is.ParameterDescription(
              name: 'minLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'maxLng': _is.ParameterDescription(
              name: 'maxLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'layers': _is.ParameterDescription(
              name: 'layers',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'zoom': _is.ParameterDescription(
              name: 'zoom',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['map'] as _iubf31b4.MapEndpoint).getMapMarkers(
                    session,
                    minLat: params['minLat'],
                    maxLat: params['maxLat'],
                    minLng: params['minLng'],
                    maxLng: params['maxLng'],
                    layers: params['layers'],
                    zoom: params['zoom'],
                    limit: params['limit'],
                  ),
        ),
        'getRoute': _is.MethodConnector(
          name: 'getRoute',
          params: {
            'originLat': _is.ParameterDescription(
              name: 'originLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'originLng': _is.ParameterDescription(
              name: 'originLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destLat': _is.ParameterDescription(
              name: 'destLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destLng': _is.ParameterDescription(
              name: 'destLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'mode': _is.ParameterDescription(
              name: 'mode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['map'] as _iubf31b4.MapEndpoint).getRoute(
                session,
                originLat: params['originLat'],
                originLng: params['originLng'],
                destLat: params['destLat'],
                destLng: params['destLng'],
                mode: params['mode'],
              ),
        ),
      },
    );
    connectors['memory'] = _is.EndpointConnector(
      name: 'memory',
      endpoint: endpoints['memory']!,
      methodConnectors: {
        'listMemories': _is.MethodConnector(
          name: 'listMemories',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['memory'] as _i0ojblse.MemoryEndpoint)
                  .listMemories(
                    session,
                    placeId: params['placeId'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'submitMemory': _is.MethodConnector(
          name: 'submitMemory',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'approximateYear': _is.ParameterDescription(
              name: 'approximateYear',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'photoUrl': _is.ParameterDescription(
              name: 'photoUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'attributionPreference': _is.ParameterDescription(
              name: 'attributionPreference',
              type: _is.getType<_ioty559u.AttributionPreference>(),
              nullable: false,
            ),
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['memory'] as _i0ojblse.MemoryEndpoint)
                  .submitMemory(
                    session,
                    placeId: params['placeId'],
                    title: params['title'],
                    description: params['description'],
                    approximateYear: params['approximateYear'],
                    photoUrl: params['photoUrl'],
                    attributionPreference: params['attributionPreference'],
                    displayName: params['displayName'],
                  ),
        ),
        'deleteOwnMemory': _is.MethodConnector(
          name: 'deleteOwnMemory',
          params: {
            'memoryId': _is.ParameterDescription(
              name: 'memoryId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['memory'] as _i0ojblse.MemoryEndpoint)
                  .deleteOwnMemory(
                    session,
                    params['memoryId'],
                  ),
        ),
        'reportMemory': _is.MethodConnector(
          name: 'reportMemory',
          params: {
            'memoryId': _is.ParameterDescription(
              name: 'memoryId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'details': _is.ParameterDescription(
              name: 'details',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['memory'] as _i0ojblse.MemoryEndpoint)
                  .reportMemory(
                    session,
                    memoryId: params['memoryId'],
                    reason: params['reason'],
                    details: params['details'],
                  ),
        ),
      },
    );
    connectors['pin'] = _is.EndpointConnector(
      name: 'pin',
      endpoint: endpoints['pin']!,
      methodConnectors: {
        'getPlacePins': _is.MethodConnector(
          name: 'getPlacePins',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['pin'] as _imyft2qv.PinEndpoint).getPlacePins(
                    session,
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'submitPlacePin': _is.MethodConnector(
          name: 'submitPlacePin',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'approximateEra': _is.ParameterDescription(
              name: 'approximateEra',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'accessNotes': _is.ParameterDescription(
              name: 'accessNotes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'photoUrl': _is.ParameterDescription(
              name: 'photoUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['pin'] as _imyft2qv.PinEndpoint).submitPlacePin(
                    session,
                    name: params['name'],
                    category: params['category'],
                    description: params['description'],
                    approximateEra: params['approximateEra'],
                    accessNotes: params['accessNotes'],
                    photoUrl: params['photoUrl'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                  ),
        ),
        'deleteOwnPin': _is.MethodConnector(
          name: 'deleteOwnPin',
          params: {
            'pinId': _is.ParameterDescription(
              name: 'pinId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['pin'] as _imyft2qv.PinEndpoint).deleteOwnPin(
                    session,
                    params['pinId'],
                  ),
        ),
        'reportPlacePin': _is.MethodConnector(
          name: 'reportPlacePin',
          params: {
            'pinId': _is.ParameterDescription(
              name: 'pinId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'details': _is.ParameterDescription(
              name: 'details',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['pin'] as _imyft2qv.PinEndpoint).reportPlacePin(
                    session,
                    pinId: params['pinId'],
                    reason: params['reason'],
                    details: params['details'],
                  ),
        ),
      },
    );
    connectors['place'] = _is.EndpointConnector(
      name: 'place',
      endpoint: endpoints['place']!,
      methodConnectors: {
        'listPlaces': _is.MethodConnector(
          name: 'listPlaces',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'period': _is.ParameterDescription(
              name: 'period',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'onlyHidden': _is.ParameterDescription(
              name: 'onlyHidden',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'lat': _is.ParameterDescription(
              name: 'lat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'lng': _is.ParameterDescription(
              name: 'lng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['place'] as _ilyqdzjc.PlaceEndpoint).listPlaces(
                    session,
                    query: params['query'],
                    category: params['category'],
                    period: params['period'],
                    onlyHidden: params['onlyHidden'],
                    lat: params['lat'],
                    lng: params['lng'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getPlaceBundle': _is.MethodConnector(
          name: 'getPlaceBundle',
          params: {
            'slug': _is.ParameterDescription(
              name: 'slug',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'lat': _is.ParameterDescription(
              name: 'lat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'lng': _is.ParameterDescription(
              name: 'lng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .getPlaceBundle(
                    session,
                    params['slug'],
                    lat: params['lat'],
                    lng: params['lng'],
                  ),
        ),
        'getDailyTimeCapsule': _is.MethodConnector(
          name: 'getDailyTimeCapsule',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .getDailyTimeCapsule(session),
        ),
        'getRecommendations': _is.MethodConnector(
          name: 'getRecommendations',
          params: {
            'lat': _is.ParameterDescription(
              name: 'lat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'lng': _is.ParameterDescription(
              name: 'lng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .getRecommendations(
                    session,
                    lat: params['lat'],
                    lng: params['lng'],
                    limit: params['limit'],
                  ),
        ),
        'getAuthenticityAssets': _is.MethodConnector(
          name: 'getAuthenticityAssets',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .getAuthenticityAssets(
                    session,
                    placeId: params['placeId'],
                  ),
        ),
      },
    );
    connectors['report'] = _is.EndpointConnector(
      name: 'report',
      endpoint: endpoints['report']!,
      methodConnectors: {
        'submitDamageReport': _is.MethodConnector(
          name: 'submitDamageReport',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_i89eey9t.DamageCategory>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'photoUrl': _is.ParameterDescription(
              name: 'photoUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'exifStrippedConfirmed': _is.ParameterDescription(
              name: 'exifStrippedConfirmed',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .submitDamageReport(
                    session,
                    placeId: params['placeId'],
                    category: params['category'],
                    description: params['description'],
                    photoUrl: params['photoUrl'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    exifStrippedConfirmed: params['exifStrippedConfirmed'],
                  ),
        ),
        'getMyReports': _is.MethodConnector(
          name: 'getMyReports',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .getMyReports(session),
        ),
        'getReportStatus': _is.MethodConnector(
          name: 'getReportStatus',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .getReportStatus(
                    session,
                    params['reportId'],
                  ),
        ),
      },
    );
    connectors['story'] = _is.EndpointConnector(
      name: 'story',
      endpoint: endpoints['story']!,
      methodConnectors: {
        'listStories': _is.MethodConnector(
          name: 'listStories',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ihj4tsv1.StoryCategory?>(),
              nullable: true,
            ),
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['story'] as _iiu4mi32.StoryEndpoint).listStories(
                    session,
                    category: params['category'],
                    placeId: params['placeId'],
                    query: params['query'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getStory': _is.MethodConnector(
          name: 'getStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['story'] as _iiu4mi32.StoryEndpoint).getStory(
                    session,
                    params['storyId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
