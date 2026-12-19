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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yget001_client/src/protocol/protocol.dart' as _iio4b46s;
import '../tables/audit_log.dart' as _ivwqcbzo;
import '../tables/condition_record.dart' as _ign0ryzo;
import '../tables/damage_report.dart' as _iio7jmlg;
import '../tables/historical_asset.dart' as _ik2yt89d;
import '../tables/place.dart' as _i1bb1x6v;
import '../tables/prevention_measure.dart' as _iykcqjea;

abstract class AuthorityDashboardDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuthorityDashboardDto._({
    required this.totalMonuments,
    required this.atRiskCount,
    required this.needsAttentionCount,
    required this.openReportsCount,
    required this.pendingMemoriesCount,
    required this.pendingPinsCount,
    this.selectedPlace,
    this.conditionRecord,
    required this.preventionMeasures,
    required this.recentReports,
    required this.timelineAssets,
    required this.recentAuditLogs,
  });

  factory AuthorityDashboardDto({
    required int totalMonuments,
    required int atRiskCount,
    required int needsAttentionCount,
    required int openReportsCount,
    required int pendingMemoriesCount,
    required int pendingPinsCount,
    _i1bb1x6v.Place? selectedPlace,
    _ign0ryzo.ConditionRecord? conditionRecord,
    required List<_iykcqjea.PreventionMeasure> preventionMeasures,
    required List<_iio7jmlg.DamageReport> recentReports,
    required List<_ik2yt89d.HistoricalAsset> timelineAssets,
    required List<_ivwqcbzo.AuditLog> recentAuditLogs,
  }) = _AuthorityDashboardDtoImpl;

  factory AuthorityDashboardDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AuthorityDashboardDto(
      totalMonuments: jsonSerialization['totalMonuments'] as int,
      atRiskCount: jsonSerialization['atRiskCount'] as int,
      needsAttentionCount: jsonSerialization['needsAttentionCount'] as int,
      openReportsCount: jsonSerialization['openReportsCount'] as int,
      pendingMemoriesCount: jsonSerialization['pendingMemoriesCount'] as int,
      pendingPinsCount: jsonSerialization['pendingPinsCount'] as int,
      selectedPlace: jsonSerialization['selectedPlace'] == null
          ? null
          : _iio4b46s.Protocol().deserialize<_i1bb1x6v.Place>(
              jsonSerialization['selectedPlace'],
            ),
      conditionRecord: jsonSerialization['conditionRecord'] == null
          ? null
          : _iio4b46s.Protocol().deserialize<_ign0ryzo.ConditionRecord>(
              jsonSerialization['conditionRecord'],
            ),
      preventionMeasures: _iio4b46s.Protocol()
          .deserialize<List<_iykcqjea.PreventionMeasure>>(
            jsonSerialization['preventionMeasures'],
          ),
      recentReports: _iio4b46s.Protocol()
          .deserialize<List<_iio7jmlg.DamageReport>>(
            jsonSerialization['recentReports'],
          ),
      timelineAssets: _iio4b46s.Protocol()
          .deserialize<List<_ik2yt89d.HistoricalAsset>>(
            jsonSerialization['timelineAssets'],
          ),
      recentAuditLogs: _iio4b46s.Protocol()
          .deserialize<List<_ivwqcbzo.AuditLog>>(
            jsonSerialization['recentAuditLogs'],
          ),
    );
  }

  int totalMonuments;

  int atRiskCount;

  int needsAttentionCount;

  int openReportsCount;

  int pendingMemoriesCount;

  int pendingPinsCount;

  _i1bb1x6v.Place? selectedPlace;

  _ign0ryzo.ConditionRecord? conditionRecord;

  List<_iykcqjea.PreventionMeasure> preventionMeasures;

  List<_iio7jmlg.DamageReport> recentReports;

  List<_ik2yt89d.HistoricalAsset> timelineAssets;

  List<_ivwqcbzo.AuditLog> recentAuditLogs;

  /// Returns a shallow copy of this [AuthorityDashboardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuthorityDashboardDto copyWith({
    int? totalMonuments,
    int? atRiskCount,
    int? needsAttentionCount,
    int? openReportsCount,
    int? pendingMemoriesCount,
    int? pendingPinsCount,
    _i1bb1x6v.Place? selectedPlace =
        const _UndefinedAuthorityDashboardDto$selectedPlace(),
    _ign0ryzo.ConditionRecord? conditionRecord =
        const _UndefinedAuthorityDashboardDto$conditionRecord(),
    List<_iykcqjea.PreventionMeasure>? preventionMeasures,
    List<_iio7jmlg.DamageReport>? recentReports,
    List<_ik2yt89d.HistoricalAsset>? timelineAssets,
    List<_ivwqcbzo.AuditLog>? recentAuditLogs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthorityDashboardDto',
      'totalMonuments': totalMonuments,
      'atRiskCount': atRiskCount,
      'needsAttentionCount': needsAttentionCount,
      'openReportsCount': openReportsCount,
      'pendingMemoriesCount': pendingMemoriesCount,
      'pendingPinsCount': pendingPinsCount,
      if (selectedPlace != null) 'selectedPlace': selectedPlace?.toJson(),
      if (conditionRecord != null) 'conditionRecord': conditionRecord?.toJson(),
      'preventionMeasures': preventionMeasures.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'recentReports': recentReports.toJson(valueToJson: (v) => v.toJson()),
      'timelineAssets': timelineAssets.toJson(valueToJson: (v) => v.toJson()),
      'recentAuditLogs': recentAuditLogs.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthorityDashboardDto',
      'totalMonuments': totalMonuments,
      'atRiskCount': atRiskCount,
      'needsAttentionCount': needsAttentionCount,
      'openReportsCount': openReportsCount,
      'pendingMemoriesCount': pendingMemoriesCount,
      'pendingPinsCount': pendingPinsCount,
      if (selectedPlace != null)
        'selectedPlace': selectedPlace?.toJsonForProtocol(),
      if (conditionRecord != null)
        'conditionRecord': conditionRecord?.toJsonForProtocol(),
      'preventionMeasures': preventionMeasures.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentReports': recentReports.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'timelineAssets': timelineAssets.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentAuditLogs': recentAuditLogs.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedAuthorityDashboardDto$selectedPlace
    extends _isc.UndefinedSentinel
    implements _i1bb1x6v.Place {
  const _UndefinedAuthorityDashboardDto$selectedPlace();
}

class _UndefinedAuthorityDashboardDto$conditionRecord
    extends _isc.UndefinedSentinel
    implements _ign0ryzo.ConditionRecord {
  const _UndefinedAuthorityDashboardDto$conditionRecord();
}

class _AuthorityDashboardDtoImpl extends AuthorityDashboardDto {
  _AuthorityDashboardDtoImpl({
    required int totalMonuments,
    required int atRiskCount,
    required int needsAttentionCount,
    required int openReportsCount,
    required int pendingMemoriesCount,
    required int pendingPinsCount,
    _i1bb1x6v.Place? selectedPlace,
    _ign0ryzo.ConditionRecord? conditionRecord,
    required List<_iykcqjea.PreventionMeasure> preventionMeasures,
    required List<_iio7jmlg.DamageReport> recentReports,
    required List<_ik2yt89d.HistoricalAsset> timelineAssets,
    required List<_ivwqcbzo.AuditLog> recentAuditLogs,
  }) : super._(
         totalMonuments: totalMonuments,
         atRiskCount: atRiskCount,
         needsAttentionCount: needsAttentionCount,
         openReportsCount: openReportsCount,
         pendingMemoriesCount: pendingMemoriesCount,
         pendingPinsCount: pendingPinsCount,
         selectedPlace: selectedPlace,
         conditionRecord: conditionRecord,
         preventionMeasures: preventionMeasures,
         recentReports: recentReports,
         timelineAssets: timelineAssets,
         recentAuditLogs: recentAuditLogs,
       );

  /// Returns a shallow copy of this [AuthorityDashboardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuthorityDashboardDto copyWith({
    int? totalMonuments,
    int? atRiskCount,
    int? needsAttentionCount,
    int? openReportsCount,
    int? pendingMemoriesCount,
    int? pendingPinsCount,
    _i1bb1x6v.Place? selectedPlace =
        const _UndefinedAuthorityDashboardDto$selectedPlace(),
    _ign0ryzo.ConditionRecord? conditionRecord =
        const _UndefinedAuthorityDashboardDto$conditionRecord(),
    List<_iykcqjea.PreventionMeasure>? preventionMeasures,
    List<_iio7jmlg.DamageReport>? recentReports,
    List<_ik2yt89d.HistoricalAsset>? timelineAssets,
    List<_ivwqcbzo.AuditLog>? recentAuditLogs,
  }) {
    return AuthorityDashboardDto(
      totalMonuments: totalMonuments ?? this.totalMonuments,
      atRiskCount: atRiskCount ?? this.atRiskCount,
      needsAttentionCount: needsAttentionCount ?? this.needsAttentionCount,
      openReportsCount: openReportsCount ?? this.openReportsCount,
      pendingMemoriesCount: pendingMemoriesCount ?? this.pendingMemoriesCount,
      pendingPinsCount: pendingPinsCount ?? this.pendingPinsCount,
      selectedPlace: selectedPlace is _isc.UndefinedSentinel
          ? this.selectedPlace?.copyWith()
          : selectedPlace,
      conditionRecord: conditionRecord is _isc.UndefinedSentinel
          ? this.conditionRecord?.copyWith()
          : conditionRecord,
      preventionMeasures:
          preventionMeasures ??
          this.preventionMeasures.map((e0) => e0.copyWith()).toList(),
      recentReports:
          recentReports ??
          this.recentReports.map((e0) => e0.copyWith()).toList(),
      timelineAssets:
          timelineAssets ??
          this.timelineAssets.map((e0) => e0.copyWith()).toList(),
      recentAuditLogs:
          recentAuditLogs ??
          this.recentAuditLogs.map((e0) => e0.copyWith()).toList(),
    );
  }
}
