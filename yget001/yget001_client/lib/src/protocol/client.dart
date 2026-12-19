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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yget001_client/src/protocol/dtos/authority_dashboard_dto.dart'
    as _irlcrf2j;
import 'package:yget001_client/src/protocol/dtos/daily_time_capsule_dto.dart'
    as _irstai5m;
import 'package:yget001_client/src/protocol/dtos/emergency_number_dto.dart'
    as _i6v5r33w;
import 'package:yget001_client/src/protocol/dtos/emergency_response_dto.dart'
    as _i5wm1iqz;
import 'package:yget001_client/src/protocol/dtos/guide_answer_dto.dart'
    as _irzhq6lh;
import 'package:yget001_client/src/protocol/dtos/guide_suggested_question_dto.dart'
    as _ijstitvb;
import 'package:yget001_client/src/protocol/dtos/health_status.dart'
    as _ij1zjg4h;
import 'package:yget001_client/src/protocol/dtos/journey_detail_dto.dart'
    as _iuyw0jyr;
import 'package:yget001_client/src/protocol/dtos/map_marker_dto.dart'
    as _i0wmg71a;
import 'package:yget001_client/src/protocol/dtos/moderation_queue_dto.dart'
    as _inf70m8u;
import 'package:yget001_client/src/protocol/dtos/paginated_audit_logs_dto.dart'
    as _ihoe27x5;
import 'package:yget001_client/src/protocol/dtos/paginated_damage_reports_dto.dart'
    as _i02csxyw;
import 'package:yget001_client/src/protocol/dtos/paginated_memories_dto.dart'
    as _i0hffflp;
import 'package:yget001_client/src/protocol/dtos/paginated_pins_dto.dart'
    as _i5jmej8f;
import 'package:yget001_client/src/protocol/dtos/paginated_places_dto.dart'
    as _ibtgrujt;
import 'package:yget001_client/src/protocol/dtos/paginated_stories_dto.dart'
    as _itz2iqyu;
import 'package:yget001_client/src/protocol/dtos/place_bundle_dto.dart'
    as _imf0er2u;
import 'package:yget001_client/src/protocol/dtos/place_export_dto.dart'
    as _ij345bvr;
import 'package:yget001_client/src/protocol/dtos/profile_summary_dto.dart'
    as _is8cqb38;
import 'package:yget001_client/src/protocol/dtos/recommendation_dto.dart'
    as _i037hwwb;
import 'package:yget001_client/src/protocol/dtos/route_result_dto.dart'
    as _i5to990j;
import 'package:yget001_client/src/protocol/dtos/visitor_advisory_dto.dart'
    as _isno1qla;
import 'package:yget001_client/src/protocol/dtos/walk_plan_dto.dart'
    as _icy6jxn0;
import 'package:yget001_client/src/protocol/enums/attribution_preference.dart'
    as _iipihkxr;
import 'package:yget001_client/src/protocol/enums/condition_status.dart'
    as _iutxvdry;
import 'package:yget001_client/src/protocol/enums/damage_category.dart'
    as _i16b1f60;
import 'package:yget001_client/src/protocol/enums/damage_report_status.dart'
    as _igxae6zy;
import 'package:yget001_client/src/protocol/enums/moderation_status.dart'
    as _iaroxuxo;
import 'package:yget001_client/src/protocol/enums/prevention_category.dart'
    as _i7wqpi80;
import 'package:yget001_client/src/protocol/enums/prevention_priority.dart'
    as _i933zv0g;
import 'package:yget001_client/src/protocol/enums/prevention_status.dart'
    as _i10mlzd9;
import 'package:yget001_client/src/protocol/enums/review_state.dart'
    as _izwvrr78;
import 'package:yget001_client/src/protocol/enums/story_category.dart'
    as _ixox2nwp;
import 'package:yget001_client/src/protocol/enums/target_entity_type.dart'
    as _ihpfj5gg;
import 'package:yget001_client/src/protocol/greetings/greeting.dart'
    as _ial0z2fx;
import 'package:yget001_client/src/protocol/tables/condition_record.dart'
    as _ivlm7sg8;
import 'package:yget001_client/src/protocol/tables/damage_report.dart'
    as _iraxcl23;
import 'package:yget001_client/src/protocol/tables/historical_asset.dart'
    as _iaioxyc3;
import 'package:yget001_client/src/protocol/tables/journey.dart' as _i56mbay1;
import 'package:yget001_client/src/protocol/tables/memory.dart' as _i3gu18zf;
import 'package:yget001_client/src/protocol/tables/place_pin.dart' as _ia2p5opc;
import 'package:yget001_client/src/protocol/tables/prevention_measure.dart'
    as _isk48ico;
import 'package:yget001_client/src/protocol/tables/saved_discovery.dart'
    as _inoa5cib;
import 'package:yget001_client/src/protocol/tables/story.dart' as _ibsjujbe;
import 'package:yget001_client/src/protocol/tables/user_collection.dart'
    as _igbo8an3;
import 'package:yget001_client/src/protocol/tables/user_progress.dart'
    as _i72cee00;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Role-gated Government Heritage Panel endpoint.
/// Strictly rejects unauthenticated or citizen-role callers on every method.
/// {@category Endpoint}
class EndpointAuthority extends _isc.EndpointRef {
  EndpointAuthority(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'authority';

  _ida.Future<_irlcrf2j.AuthorityDashboardDto> getAuthorityDashboard({
    int? selectedPlaceId,
  }) => caller.callServerEndpoint<_irlcrf2j.AuthorityDashboardDto>(
    'authority',
    'getAuthorityDashboard',
    {'selectedPlaceId': selectedPlaceId},
  );

  _ida.Future<_i02csxyw.PaginatedDamageReportsDto> listReports({
    _igxae6zy.DamageReportStatus? status,
    int? placeId,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<_i02csxyw.PaginatedDamageReportsDto>(
    'authority',
    'listReports',
    {
      'status': status,
      'placeId': placeId,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_iraxcl23.DamageReport> updateReportStatus({
    required int reportId,
    required _igxae6zy.DamageReportStatus newStatus,
    String? officialNote,
  }) => caller.callServerEndpoint<_iraxcl23.DamageReport>(
    'authority',
    'updateReportStatus',
    {
      'reportId': reportId,
      'newStatus': newStatus,
      'officialNote': officialNote,
    },
  );

  _ida.Future<_ivlm7sg8.ConditionRecord> upsertConditionRecord({
    required int placeId,
    required _iutxvdry.ConditionStatus status,
    required String summary,
    required String sourceName,
    required String sourceUrl,
    required String assessedDate,
    required String assessedBy,
  }) => caller.callServerEndpoint<_ivlm7sg8.ConditionRecord>(
    'authority',
    'upsertConditionRecord',
    {
      'placeId': placeId,
      'status': status,
      'summary': summary,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'assessedDate': assessedDate,
      'assessedBy': assessedBy,
    },
  );

  _ida.Future<_isk48ico.PreventionMeasure> upsertPreventionMeasure({
    int? measureId,
    required int placeId,
    required _i7wqpi80.PreventionCategory category,
    required String title,
    required String description,
    required _i933zv0g.PreventionPriority priority,
    required _i10mlzd9.PreventionStatus status,
    required String responsibleDepartment,
    required String sourceName,
    required String sourceUrl,
    required _izwvrr78.ReviewState reviewState,
  }) => caller.callServerEndpoint<_isk48ico.PreventionMeasure>(
    'authority',
    'upsertPreventionMeasure',
    {
      'measureId': measureId,
      'placeId': placeId,
      'category': category,
      'title': title,
      'description': description,
      'priority': priority,
      'status': status,
      'responsibleDepartment': responsibleDepartment,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'reviewState': reviewState,
    },
  );

  _ida.Future<_ij345bvr.PlaceExportDto> exportPlaceSummary(int placeId) =>
      caller.callServerEndpoint<_ij345bvr.PlaceExportDto>(
        'authority',
        'exportPlaceSummary',
        {'placeId': placeId},
      );

  _ida.Future<_ihoe27x5.PaginatedAuditLogsDto> getAuditLog({
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<_ihoe27x5.PaginatedAuditLogsDto>(
    'authority',
    'getAuditLog',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_inf70m8u.ModerationQueueDto> listModerationQueue() =>
      caller.callServerEndpoint<_inf70m8u.ModerationQueueDto>(
        'authority',
        'listModerationQueue',
        {},
      );

  _ida.Future<_i3gu18zf.Memory> moderateMemory({
    required int memoryId,
    required _iaroxuxo.ModerationStatus newStatus,
  }) => caller.callServerEndpoint<_i3gu18zf.Memory>(
    'authority',
    'moderateMemory',
    {
      'memoryId': memoryId,
      'newStatus': newStatus,
    },
  );

  _ida.Future<_ia2p5opc.PlacePin> moderatePin({
    required int pinId,
    required _iaroxuxo.ModerationStatus newStatus,
  }) => caller.callServerEndpoint<_ia2p5opc.PlacePin>(
    'authority',
    'moderatePin',
    {
      'pinId': pinId,
      'newStatus': newStatus,
    },
  );
}

/// {@category Endpoint}
class EndpointCollection extends _isc.EndpointRef {
  EndpointCollection(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'collection';

  _ida.Future<List<_igbo8an3.UserCollection>> getMyCollections() =>
      caller.callServerEndpoint<List<_igbo8an3.UserCollection>>(
        'collection',
        'getMyCollections',
        {},
      );

  _ida.Future<_igbo8an3.UserCollection> createCollection({
    required String name,
    required String description,
  }) => caller.callServerEndpoint<_igbo8an3.UserCollection>(
    'collection',
    'createCollection',
    {
      'name': name,
      'description': description,
    },
  );

  _ida.Future<List<_inoa5cib.SavedDiscovery>> getMySaved() =>
      caller.callServerEndpoint<List<_inoa5cib.SavedDiscovery>>(
        'collection',
        'getMySaved',
        {},
      );

  _ida.Future<_inoa5cib.SavedDiscovery> saveDiscovery({
    required _ihpfj5gg.TargetEntityType targetType,
    required int targetId,
    int? collectionId,
    String? note,
  }) => caller.callServerEndpoint<_inoa5cib.SavedDiscovery>(
    'collection',
    'saveDiscovery',
    {
      'targetType': targetType,
      'targetId': targetId,
      'collectionId': collectionId,
      'note': note,
    },
  );

  _ida.Future<bool> removeSavedDiscovery(int savedId) =>
      caller.callServerEndpoint<bool>(
        'collection',
        'removeSavedDiscovery',
        {'savedId': savedId},
      );

  _ida.Future<_is8cqb38.ProfileSummaryDto> getMyProfileSummary() =>
      caller.callServerEndpoint<_is8cqb38.ProfileSummaryDto>(
        'collection',
        'getMyProfileSummary',
        {},
      );

  /// User-controlled deletion of personal app data (GDPR-style privacy control).
  _ida.Future<bool> deleteMyAccountData() => caller.callServerEndpoint<bool>(
    'collection',
    'deleteMyAccountData',
    {},
  );
}

/// {@category Endpoint}
class EndpointCondition extends _isc.EndpointRef {
  EndpointCondition(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'condition';

  _ida.Future<_ivlm7sg8.ConditionRecord> getConditionRecord(int placeId) =>
      caller.callServerEndpoint<_ivlm7sg8.ConditionRecord>(
        'condition',
        'getConditionRecord',
        {'placeId': placeId},
      );

  _ida.Future<List<_ivlm7sg8.ConditionRecord>> listConditionHistory(
    int placeId,
  ) => caller.callServerEndpoint<List<_ivlm7sg8.ConditionRecord>>(
    'condition',
    'listConditionHistory',
    {'placeId': placeId},
  );

  _ida.Future<List<_isk48ico.PreventionMeasure>> getPreventionMeasures(
    int placeId,
  ) => caller.callServerEndpoint<List<_isk48ico.PreventionMeasure>>(
    'condition',
    'getPreventionMeasures',
    {'placeId': placeId},
  );

  _ida.Future<List<_isno1qla.VisitorAdvisoryDto>> getVisitorAdvisories(
    int placeId,
  ) => caller.callServerEndpoint<List<_isno1qla.VisitorAdvisoryDto>>(
    'condition',
    'getVisitorAdvisories',
    {'placeId': placeId},
  );
}

/// {@category Endpoint}
class EndpointEmergency extends _isc.EndpointRef {
  EndpointEmergency(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emergency';

  _ida.Future<_i5wm1iqz.EmergencyResponseDto> getNearbyEmergencyServices({
    required double lat,
    required double lng,
    required int radiusMeters,
    List<String>? types,
  }) => caller.callServerEndpoint<_i5wm1iqz.EmergencyResponseDto>(
    'emergency',
    'getNearbyEmergencyServices',
    {
      'lat': lat,
      'lng': lng,
      'radiusMeters': radiusMeters,
      'types': types,
    },
  );

  _ida.Future<List<_i6v5r33w.EmergencyNumberDto>> getEmergencyNumbers() =>
      caller.callServerEndpoint<List<_i6v5r33w.EmergencyNumberDto>>(
        'emergency',
        'getEmergencyNumbers',
        {},
      );
}

/// Footsteps AI — Grounded Heritage Guide endpoint group.
/// {@category Endpoint}
class EndpointGuide extends _isc.EndpointRef {
  EndpointGuide(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'guide';

  _ida.Future<List<_ijstitvb.GuideSuggestedQuestionDto>> getSuggestedQuestions(
    int placeId,
  ) => caller.callServerEndpoint<List<_ijstitvb.GuideSuggestedQuestionDto>>(
    'guide',
    'getSuggestedQuestions',
    {'placeId': placeId},
  );

  _ida.Future<_irzhq6lh.GuideAnswerDto> askGuide({
    required int placeId,
    required String question,
    required String language,
  }) => caller.callServerEndpoint<_irzhq6lh.GuideAnswerDto>(
    'guide',
    'askGuide',
    {
      'placeId': placeId,
      'question': question,
      'language': language,
    },
  );

  _ida.Future<_irzhq6lh.GuideAnswerDto> explainStory({
    required int storyId,
    required String language,
  }) => caller.callServerEndpoint<_irzhq6lh.GuideAnswerDto>(
    'guide',
    'explainStory',
    {
      'storyId': storyId,
      'language': language,
    },
  );

  _ida.Future<_icy6jxn0.WalkPlanDto> planWalk({
    required int minutesAvailable,
    required List<String> interests,
    double? lat,
    double? lng,
    required bool saveAsDraft,
  }) => caller.callServerEndpoint<_icy6jxn0.WalkPlanDto>(
    'guide',
    'planWalk',
    {
      'minutesAvailable': minutesAvailable,
      'interests': interests,
      'lat': lat,
      'lng': lng,
      'saveAsDraft': saveAsDraft,
    },
  );

  _ida.Future<bool> submitFeedback({
    required int placeId,
    required String question,
    required String answerSnippet,
    required List<String> citedIds,
    required bool isHelpful,
    required String modelVersion,
  }) => caller.callServerEndpoint<bool>(
    'guide',
    'submitFeedback',
    {
      'placeId': placeId,
      'question': question,
      'answerSnippet': answerSnippet,
      'citedIds': citedIds,
      'isHelpful': isHelpful,
      'modelVersion': modelVersion,
    },
  );
}

/// {@category Endpoint}
class EndpointHealth extends _isc.EndpointRef {
  EndpointHealth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'health';

  _ida.Future<_ij1zjg4h.AppHealthStatus> ping() =>
      caller.callServerEndpoint<_ij1zjg4h.AppHealthStatus>(
        'health',
        'ping',
        {},
      );
}

/// {@category Endpoint}
class EndpointJourney extends _isc.EndpointRef {
  EndpointJourney(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'journey';

  _ida.Future<List<_i56mbay1.Journey>> listJourneys({
    required bool includeDrafts,
  }) => caller.callServerEndpoint<List<_i56mbay1.Journey>>(
    'journey',
    'listJourneys',
    {'includeDrafts': includeDrafts},
  );

  _ida.Future<_iuyw0jyr.JourneyDetailDto> getJourneyDetail(
    int journeyId, {
    double? lat,
    double? lng,
  }) => caller.callServerEndpoint<_iuyw0jyr.JourneyDetailDto>(
    'journey',
    'getJourneyDetail',
    {
      'journeyId': journeyId,
      'lat': lat,
      'lng': lng,
    },
  );

  _ida.Future<_i72cee00.UserProgress> updateJourneyProgress({
    required int journeyId,
    int? completedStopId,
    int? currentStopOrder,
    bool? isPaused,
  }) => caller.callServerEndpoint<_i72cee00.UserProgress>(
    'journey',
    'updateJourneyProgress',
    {
      'journeyId': journeyId,
      'completedStopId': completedStopId,
      'currentStopOrder': currentStopOrder,
      'isPaused': isPaused,
    },
  );
}

/// {@category Endpoint}
class EndpointMap extends _isc.EndpointRef {
  EndpointMap(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'map';

  _ida.Future<List<_i0wmg71a.MapMarkerDto>> getMapMarkers({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    required List<String> layers,
    required double zoom,
    int? limit,
  }) => caller.callServerEndpoint<List<_i0wmg71a.MapMarkerDto>>(
    'map',
    'getMapMarkers',
    {
      'minLat': minLat,
      'maxLat': maxLat,
      'minLng': minLng,
      'maxLng': maxLng,
      'layers': layers,
      'zoom': zoom,
      'limit': limit,
    },
  );

  _ida.Future<_i5to990j.RouteResultDto> getRoute({
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    required String mode,
  }) => caller.callServerEndpoint<_i5to990j.RouteResultDto>(
    'map',
    'getRoute',
    {
      'originLat': originLat,
      'originLng': originLng,
      'destLat': destLat,
      'destLng': destLng,
      'mode': mode,
    },
  );
}

/// {@category Endpoint}
class EndpointMemory extends _isc.EndpointRef {
  EndpointMemory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'memory';

  _ida.Future<_i0hffflp.PaginatedMemoriesDto> listMemories({
    int? placeId,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<_i0hffflp.PaginatedMemoriesDto>(
    'memory',
    'listMemories',
    {
      'placeId': placeId,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_i3gu18zf.Memory> submitMemory({
    required int placeId,
    required String title,
    required String description,
    String? approximateYear,
    String? photoUrl,
    required _iipihkxr.AttributionPreference attributionPreference,
    String? displayName,
  }) => caller.callServerEndpoint<_i3gu18zf.Memory>(
    'memory',
    'submitMemory',
    {
      'placeId': placeId,
      'title': title,
      'description': description,
      'approximateYear': approximateYear,
      'photoUrl': photoUrl,
      'attributionPreference': attributionPreference,
      'displayName': displayName,
    },
  );

  _ida.Future<bool> deleteOwnMemory(int memoryId) =>
      caller.callServerEndpoint<bool>(
        'memory',
        'deleteOwnMemory',
        {'memoryId': memoryId},
      );

  _ida.Future<bool> reportMemory({
    required int memoryId,
    required String reason,
    String? details,
  }) => caller.callServerEndpoint<bool>(
    'memory',
    'reportMemory',
    {
      'memoryId': memoryId,
      'reason': reason,
      'details': details,
    },
  );
}

/// {@category Endpoint}
class EndpointPin extends _isc.EndpointRef {
  EndpointPin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'pin';

  _ida.Future<_i5jmej8f.PaginatedPinsDto> getPlacePins({
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<_i5jmej8f.PaginatedPinsDto>(
    'pin',
    'getPlacePins',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_ia2p5opc.PlacePin> submitPlacePin({
    required String name,
    required String category,
    required String description,
    String? approximateEra,
    String? accessNotes,
    String? photoUrl,
    required double latitude,
    required double longitude,
  }) => caller.callServerEndpoint<_ia2p5opc.PlacePin>(
    'pin',
    'submitPlacePin',
    {
      'name': name,
      'category': category,
      'description': description,
      'approximateEra': approximateEra,
      'accessNotes': accessNotes,
      'photoUrl': photoUrl,
      'latitude': latitude,
      'longitude': longitude,
    },
  );

  _ida.Future<bool> deleteOwnPin(int pinId) => caller.callServerEndpoint<bool>(
    'pin',
    'deleteOwnPin',
    {'pinId': pinId},
  );

  _ida.Future<bool> reportPlacePin({
    required int pinId,
    required String reason,
    String? details,
  }) => caller.callServerEndpoint<bool>(
    'pin',
    'reportPlacePin',
    {
      'pinId': pinId,
      'reason': reason,
      'details': details,
    },
  );
}

/// {@category Endpoint}
class EndpointPlace extends _isc.EndpointRef {
  EndpointPlace(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'place';

  _ida.Future<_ibtgrujt.PaginatedPlacesDto> listPlaces({
    String? query,
    String? category,
    String? period,
    required bool onlyHidden,
    double? lat,
    double? lng,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<_ibtgrujt.PaginatedPlacesDto>(
    'place',
    'listPlaces',
    {
      'query': query,
      'category': category,
      'period': period,
      'onlyHidden': onlyHidden,
      'lat': lat,
      'lng': lng,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_imf0er2u.PlaceBundleDto> getPlaceBundle(
    String slug, {
    double? lat,
    double? lng,
  }) => caller.callServerEndpoint<_imf0er2u.PlaceBundleDto>(
    'place',
    'getPlaceBundle',
    {
      'slug': slug,
      'lat': lat,
      'lng': lng,
    },
  );

  _ida.Future<_irstai5m.DailyTimeCapsuleDto?> getDailyTimeCapsule() =>
      caller.callServerEndpoint<_irstai5m.DailyTimeCapsuleDto?>(
        'place',
        'getDailyTimeCapsule',
        {},
      );

  _ida.Future<List<_i037hwwb.RecommendationDto>> getRecommendations({
    double? lat,
    double? lng,
    int? limit,
  }) => caller.callServerEndpoint<List<_i037hwwb.RecommendationDto>>(
    'place',
    'getRecommendations',
    {
      'lat': lat,
      'lng': lng,
      'limit': limit,
    },
  );

  _ida.Future<List<_iaioxyc3.HistoricalAsset>> getAuthenticityAssets({
    int? placeId,
  }) => caller.callServerEndpoint<List<_iaioxyc3.HistoricalAsset>>(
    'place',
    'getAuthenticityAssets',
    {'placeId': placeId},
  );
}

/// {@category Endpoint}
class EndpointReport extends _isc.EndpointRef {
  EndpointReport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'report';

  _ida.Future<_iraxcl23.DamageReport> submitDamageReport({
    required int placeId,
    required _i16b1f60.DamageCategory category,
    required String description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    required bool exifStrippedConfirmed,
  }) => caller.callServerEndpoint<_iraxcl23.DamageReport>(
    'report',
    'submitDamageReport',
    {
      'placeId': placeId,
      'category': category,
      'description': description,
      'photoUrl': photoUrl,
      'latitude': latitude,
      'longitude': longitude,
      'exifStrippedConfirmed': exifStrippedConfirmed,
    },
  );

  _ida.Future<List<_iraxcl23.DamageReport>> getMyReports() =>
      caller.callServerEndpoint<List<_iraxcl23.DamageReport>>(
        'report',
        'getMyReports',
        {},
      );

  _ida.Future<_iraxcl23.DamageReport> getReportStatus(int reportId) =>
      caller.callServerEndpoint<_iraxcl23.DamageReport>(
        'report',
        'getReportStatus',
        {'reportId': reportId},
      );
}

/// {@category Endpoint}
class EndpointStory extends _isc.EndpointRef {
  EndpointStory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'story';

  _ida.Future<_itz2iqyu.PaginatedStoriesDto> listStories({
    _ixox2nwp.StoryCategory? category,
    int? placeId,
    String? query,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<_itz2iqyu.PaginatedStoriesDto>(
    'story',
    'listStories',
    {
      'category': category,
      'placeId': placeId,
      'query': query,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_ibsjujbe.Story> getStory(int storyId) =>
      caller.callServerEndpoint<_ibsjujbe.Story>(
        'story',
        'getStory',
        {'storyId': storyId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ial0z2fx.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ial0z2fx.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAuthority authority = EndpointAuthority(this);

  late final EndpointCollection collection = EndpointCollection(this);

  late final EndpointCondition condition = EndpointCondition(this);

  late final EndpointEmergency emergency = EndpointEmergency(this);

  late final EndpointGuide guide = EndpointGuide(this);

  late final EndpointHealth health = EndpointHealth(this);

  late final EndpointJourney journey = EndpointJourney(this);

  late final EndpointMap map = EndpointMap(this);

  late final EndpointMemory memory = EndpointMemory(this);

  late final EndpointPin pin = EndpointPin(this);

  late final EndpointPlace place = EndpointPlace(this);

  late final EndpointReport report = EndpointReport(this);

  late final EndpointStory story = EndpointStory(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'authority': authority,
    'collection': collection,
    'condition': condition,
    'emergency': emergency,
    'guide': guide,
    'health': health,
    'journey': journey,
    'map': map,
    'memory': memory,
    'pin': pin,
    'place': place,
    'report': report,
    'story': story,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
