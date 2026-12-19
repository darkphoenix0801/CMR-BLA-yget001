/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yget001_client/src/protocol/dtos/emergency_number_dto.dart'
    as _i6v5r33w;
import 'package:yget001_client/src/protocol/dtos/guide_suggested_question_dto.dart'
    as _ijstitvb;
import 'package:yget001_client/src/protocol/dtos/map_marker_dto.dart'
    as _i0wmg71a;
import 'package:yget001_client/src/protocol/dtos/recommendation_dto.dart'
    as _i037hwwb;
import 'package:yget001_client/src/protocol/dtos/visitor_advisory_dto.dart'
    as _isno1qla;
import 'package:yget001_client/src/protocol/tables/condition_record.dart'
    as _ivlm7sg8;
import 'package:yget001_client/src/protocol/tables/damage_report.dart'
    as _iraxcl23;
import 'package:yget001_client/src/protocol/tables/historical_asset.dart'
    as _iaioxyc3;
import 'package:yget001_client/src/protocol/tables/journey.dart' as _i56mbay1;
import 'package:yget001_client/src/protocol/tables/prevention_measure.dart'
    as _isk48ico;
import 'package:yget001_client/src/protocol/tables/saved_discovery.dart'
    as _inoa5cib;
import 'package:yget001_client/src/protocol/tables/user_collection.dart'
    as _igbo8an3;
import 'api_exception.dart' as _iozummgq;
import 'dtos/authority_dashboard_dto.dart' as _i9xopksi;
import 'dtos/daily_time_capsule_dto.dart' as _iwjl52kc;
import 'dtos/emergency_number_dto.dart' as _ir5nartv;
import 'dtos/emergency_response_dto.dart' as _ie09mst2;
import 'dtos/emergency_service_dto.dart' as _imodegmr;
import 'dtos/guide_answer_dto.dart' as _inv2720c;
import 'dtos/guide_citation_dto.dart' as _icxm230u;
import 'dtos/guide_suggested_question_dto.dart' as _is9c06mn;
import 'dtos/health_status.dart' as _imp8uwqw;
import 'dtos/journey_detail_dto.dart' as _ipw7g88t;
import 'dtos/journey_stop_detail_dto.dart' as _icn1jmmt;
import 'dtos/map_marker_dto.dart' as _it6u88my;
import 'dtos/moderation_queue_dto.dart' as _i498ccmi;
import 'dtos/paginated_audit_logs_dto.dart' as _idodmckl;
import 'dtos/paginated_damage_reports_dto.dart' as _isp17ko8;
import 'dtos/paginated_memories_dto.dart' as _iio15rld;
import 'dtos/paginated_pins_dto.dart' as _ice5pery;
import 'dtos/paginated_places_dto.dart' as _i1tzcg7m;
import 'dtos/paginated_stories_dto.dart' as _iepxyo1w;
import 'dtos/place_bundle_dto.dart' as _irkm3onr;
import 'dtos/place_export_dto.dart' as _ioc6dgn0;
import 'dtos/place_summary_dto.dart' as _ioww7eg8;
import 'dtos/profile_summary_dto.dart' as _i9e9yx8l;
import 'dtos/recommendation_dto.dart' as _ik3m8fsl;
import 'dtos/route_result_dto.dart' as _igs7gufu;
import 'dtos/route_step_dto.dart' as _ioluw0qv;
import 'dtos/visitor_advisory_dto.dart' as _i9eix74t;
import 'dtos/walk_plan_dto.dart' as _iqungok8;
import 'dtos/walk_plan_stop_dto.dart' as _ikuxgq58;
import 'enums/api_error_code.dart' as _i0uidva9;
import 'enums/app_role.dart' as _icedqyjm;
import 'enums/asset_badge.dart' as _iianiiiy;
import 'enums/attribution_preference.dart' as _ii5fhxiw;
import 'enums/condition_status.dart' as _i6ozd5uq;
import 'enums/damage_category.dart' as _i5nswlkh;
import 'enums/damage_report_status.dart' as _iq9mzczl;
import 'enums/moderation_status.dart' as _igxvlnc5;
import 'enums/place_pin_source_type.dart' as _if10mmcg;
import 'enums/prevention_category.dart' as _idvano6b;
import 'enums/prevention_priority.dart' as _i1bao2ml;
import 'enums/prevention_status.dart' as _ivivihop;
import 'enums/review_state.dart' as _iv6c548p;
import 'enums/story_category.dart' as _ibqzf7ds;
import 'enums/target_entity_type.dart' as _iqlmbqza;
import 'enums/verification_label.dart' as _i3frisak;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'tables/audit_log.dart' as _imfb0y1q;
import 'tables/condition_record.dart' as _iy2jy1vk;
import 'tables/content_report.dart' as _ichf36e1;
import 'tables/damage_report.dart' as _i2azdom1;
import 'tables/emergency_cache.dart' as _ipinsuq7;
import 'tables/guide_cache.dart' as _id1n21x0;
import 'tables/guide_feedback.dart' as _igk98yeg;
import 'tables/hidden_detail.dart' as _idr67kae;
import 'tables/historical_asset.dart' as _iaectga8;
import 'tables/journey.dart' as _i8smivnw;
import 'tables/journey_stop.dart' as _i3wn25uj;
import 'tables/memory.dart' as _ieefy279;
import 'tables/place.dart' as _i8ycvrjn;
import 'tables/place_pin.dart' as _ijwxkrxo;
import 'tables/prevention_measure.dart' as _iywgmtus;
import 'tables/route_cache.dart' as _is0gibxe;
import 'tables/saved_discovery.dart' as _igxyegjv;
import 'tables/story.dart' as _ihmvrf9q;
import 'tables/timeline_event.dart' as _imo62csj;
import 'tables/user_collection.dart' as _i0nzmjxv;
import 'tables/user_progress.dart' as _ir7b3ypq;
import 'tables/user_role.dart' as _i7le4acr;
export 'api_exception.dart';
export 'dtos/authority_dashboard_dto.dart';
export 'dtos/daily_time_capsule_dto.dart';
export 'dtos/emergency_number_dto.dart';
export 'dtos/emergency_response_dto.dart';
export 'dtos/emergency_service_dto.dart';
export 'dtos/guide_answer_dto.dart';
export 'dtos/guide_citation_dto.dart';
export 'dtos/guide_suggested_question_dto.dart';
export 'dtos/health_status.dart';
export 'dtos/journey_detail_dto.dart';
export 'dtos/journey_stop_detail_dto.dart';
export 'dtos/map_marker_dto.dart';
export 'dtos/moderation_queue_dto.dart';
export 'dtos/paginated_audit_logs_dto.dart';
export 'dtos/paginated_damage_reports_dto.dart';
export 'dtos/paginated_memories_dto.dart';
export 'dtos/paginated_pins_dto.dart';
export 'dtos/paginated_places_dto.dart';
export 'dtos/paginated_stories_dto.dart';
export 'dtos/place_bundle_dto.dart';
export 'dtos/place_export_dto.dart';
export 'dtos/place_summary_dto.dart';
export 'dtos/profile_summary_dto.dart';
export 'dtos/recommendation_dto.dart';
export 'dtos/route_result_dto.dart';
export 'dtos/route_step_dto.dart';
export 'dtos/visitor_advisory_dto.dart';
export 'dtos/walk_plan_dto.dart';
export 'dtos/walk_plan_stop_dto.dart';
export 'enums/api_error_code.dart';
export 'enums/app_role.dart';
export 'enums/asset_badge.dart';
export 'enums/attribution_preference.dart';
export 'enums/condition_status.dart';
export 'enums/damage_category.dart';
export 'enums/damage_report_status.dart';
export 'enums/moderation_status.dart';
export 'enums/place_pin_source_type.dart';
export 'enums/prevention_category.dart';
export 'enums/prevention_priority.dart';
export 'enums/prevention_status.dart';
export 'enums/review_state.dart';
export 'enums/story_category.dart';
export 'enums/target_entity_type.dart';
export 'enums/verification_label.dart';
export 'greetings/greeting.dart';
export 'tables/audit_log.dart';
export 'tables/condition_record.dart';
export 'tables/content_report.dart';
export 'tables/damage_report.dart';
export 'tables/emergency_cache.dart';
export 'tables/guide_cache.dart';
export 'tables/guide_feedback.dart';
export 'tables/hidden_detail.dart';
export 'tables/historical_asset.dart';
export 'tables/journey.dart';
export 'tables/journey_stop.dart';
export 'tables/memory.dart';
export 'tables/place.dart';
export 'tables/place_pin.dart';
export 'tables/prevention_measure.dart';
export 'tables/route_cache.dart';
export 'tables/saved_discovery.dart';
export 'tables/story.dart';
export 'tables/timeline_event.dart';
export 'tables/user_collection.dart';
export 'tables/user_progress.dart';
export 'tables/user_role.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iozummgq.AppApiException>,
          _isc.getType<_i9xopksi.AuthorityDashboardDto>,
          _isc.getType<_iwjl52kc.DailyTimeCapsuleDto>,
          _isc.getType<_ir5nartv.EmergencyNumberDto>,
          _isc.getType<_ie09mst2.EmergencyResponseDto>,
          _isc.getType<_imodegmr.EmergencyServiceDto>,
          _isc.getType<_inv2720c.GuideAnswerDto>,
          _isc.getType<_icxm230u.GuideCitationDto>,
          _isc.getType<_is9c06mn.GuideSuggestedQuestionDto>,
          _isc.getType<_imp8uwqw.AppHealthStatus>,
          _isc.getType<_ipw7g88t.JourneyDetailDto>,
          _isc.getType<_icn1jmmt.JourneyStopDetailDto>,
          _isc.getType<_it6u88my.MapMarkerDto>,
          _isc.getType<_i498ccmi.ModerationQueueDto>,
          _isc.getType<_idodmckl.PaginatedAuditLogsDto>,
          _isc.getType<_isp17ko8.PaginatedDamageReportsDto>,
          _isc.getType<_iio15rld.PaginatedMemoriesDto>,
          _isc.getType<_ice5pery.PaginatedPinsDto>,
          _isc.getType<_i1tzcg7m.PaginatedPlacesDto>,
          _isc.getType<_iepxyo1w.PaginatedStoriesDto>,
          _isc.getType<_irkm3onr.PlaceBundleDto>,
          _isc.getType<_ioc6dgn0.PlaceExportDto>,
          _isc.getType<_ioww7eg8.PlaceSummaryDto>,
          _isc.getType<_i9e9yx8l.ProfileSummaryDto>,
          _isc.getType<_ik3m8fsl.RecommendationDto>,
          _isc.getType<_igs7gufu.RouteResultDto>,
          _isc.getType<_ioluw0qv.RouteStepDto>,
          _isc.getType<_i9eix74t.VisitorAdvisoryDto>,
          _isc.getType<_iqungok8.WalkPlanDto>,
          _isc.getType<_ikuxgq58.WalkPlanStopDto>,
          _isc.getType<_i0uidva9.ApiErrorCode>,
          _isc.getType<_icedqyjm.AppRole>,
          _isc.getType<_iianiiiy.AssetBadge>,
          _isc.getType<_ii5fhxiw.AttributionPreference>,
          _isc.getType<_i6ozd5uq.ConditionStatus>,
          _isc.getType<_i5nswlkh.DamageCategory>,
          _isc.getType<_iq9mzczl.DamageReportStatus>,
          _isc.getType<_igxvlnc5.ModerationStatus>,
          _isc.getType<_if10mmcg.PlacePinSourceType>,
          _isc.getType<_idvano6b.PreventionCategory>,
          _isc.getType<_i1bao2ml.PreventionPriority>,
          _isc.getType<_ivivihop.PreventionStatus>,
          _isc.getType<_iv6c548p.ReviewState>,
          _isc.getType<_ibqzf7ds.StoryCategory>,
          _isc.getType<_iqlmbqza.TargetEntityType>,
          _isc.getType<_i3frisak.VerificationLabel>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_imfb0y1q.AuditLog>,
          _isc.getType<_iy2jy1vk.ConditionRecord>,
          _isc.getType<_ichf36e1.ContentReport>,
          _isc.getType<_i2azdom1.DamageReport>,
          _isc.getType<_ipinsuq7.EmergencyCache>,
          _isc.getType<_id1n21x0.GuideCache>,
          _isc.getType<_igk98yeg.GuideFeedback>,
          _isc.getType<_idr67kae.HiddenDetail>,
          _isc.getType<_iaectga8.HistoricalAsset>,
          _isc.getType<_i8smivnw.Journey>,
          _isc.getType<_i3wn25uj.JourneyStop>,
          _isc.getType<_ieefy279.Memory>,
          _isc.getType<_i8ycvrjn.Place>,
          _isc.getType<_ijwxkrxo.PlacePin>,
          _isc.getType<_iywgmtus.PreventionMeasure>,
          _isc.getType<_is0gibxe.RouteCache>,
          _isc.getType<_igxyegjv.SavedDiscovery>,
          _isc.getType<_ihmvrf9q.Story>,
          _isc.getType<_imo62csj.TimelineEvent>,
          _isc.getType<_i0nzmjxv.UserCollection>,
          _isc.getType<_ir7b3ypq.UserProgress>,
          _isc.getType<_i7le4acr.UserRole>,
          _isc.getType<_iozummgq.AppApiException?>,
          _isc.getType<_i9xopksi.AuthorityDashboardDto?>,
          _isc.getType<_iwjl52kc.DailyTimeCapsuleDto?>,
          _isc.getType<_ir5nartv.EmergencyNumberDto?>,
          _isc.getType<_ie09mst2.EmergencyResponseDto?>,
          _isc.getType<_imodegmr.EmergencyServiceDto?>,
          _isc.getType<_inv2720c.GuideAnswerDto?>,
          _isc.getType<_icxm230u.GuideCitationDto?>,
          _isc.getType<_is9c06mn.GuideSuggestedQuestionDto?>,
          _isc.getType<_imp8uwqw.AppHealthStatus?>,
          _isc.getType<_ipw7g88t.JourneyDetailDto?>,
          _isc.getType<_icn1jmmt.JourneyStopDetailDto?>,
          _isc.getType<_it6u88my.MapMarkerDto?>,
          _isc.getType<_i498ccmi.ModerationQueueDto?>,
          _isc.getType<_idodmckl.PaginatedAuditLogsDto?>,
          _isc.getType<_isp17ko8.PaginatedDamageReportsDto?>,
          _isc.getType<_iio15rld.PaginatedMemoriesDto?>,
          _isc.getType<_ice5pery.PaginatedPinsDto?>,
          _isc.getType<_i1tzcg7m.PaginatedPlacesDto?>,
          _isc.getType<_iepxyo1w.PaginatedStoriesDto?>,
          _isc.getType<_irkm3onr.PlaceBundleDto?>,
          _isc.getType<_ioc6dgn0.PlaceExportDto?>,
          _isc.getType<_ioww7eg8.PlaceSummaryDto?>,
          _isc.getType<_i9e9yx8l.ProfileSummaryDto?>,
          _isc.getType<_ik3m8fsl.RecommendationDto?>,
          _isc.getType<_igs7gufu.RouteResultDto?>,
          _isc.getType<_ioluw0qv.RouteStepDto?>,
          _isc.getType<_i9eix74t.VisitorAdvisoryDto?>,
          _isc.getType<_iqungok8.WalkPlanDto?>,
          _isc.getType<_ikuxgq58.WalkPlanStopDto?>,
          _isc.getType<_i0uidva9.ApiErrorCode?>,
          _isc.getType<_icedqyjm.AppRole?>,
          _isc.getType<_iianiiiy.AssetBadge?>,
          _isc.getType<_ii5fhxiw.AttributionPreference?>,
          _isc.getType<_i6ozd5uq.ConditionStatus?>,
          _isc.getType<_i5nswlkh.DamageCategory?>,
          _isc.getType<_iq9mzczl.DamageReportStatus?>,
          _isc.getType<_igxvlnc5.ModerationStatus?>,
          _isc.getType<_if10mmcg.PlacePinSourceType?>,
          _isc.getType<_idvano6b.PreventionCategory?>,
          _isc.getType<_i1bao2ml.PreventionPriority?>,
          _isc.getType<_ivivihop.PreventionStatus?>,
          _isc.getType<_iv6c548p.ReviewState?>,
          _isc.getType<_ibqzf7ds.StoryCategory?>,
          _isc.getType<_iqlmbqza.TargetEntityType?>,
          _isc.getType<_i3frisak.VerificationLabel?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_imfb0y1q.AuditLog?>,
          _isc.getType<_iy2jy1vk.ConditionRecord?>,
          _isc.getType<_ichf36e1.ContentReport?>,
          _isc.getType<_i2azdom1.DamageReport?>,
          _isc.getType<_ipinsuq7.EmergencyCache?>,
          _isc.getType<_id1n21x0.GuideCache?>,
          _isc.getType<_igk98yeg.GuideFeedback?>,
          _isc.getType<_idr67kae.HiddenDetail?>,
          _isc.getType<_iaectga8.HistoricalAsset?>,
          _isc.getType<_i8smivnw.Journey?>,
          _isc.getType<_i3wn25uj.JourneyStop?>,
          _isc.getType<_ieefy279.Memory?>,
          _isc.getType<_i8ycvrjn.Place?>,
          _isc.getType<_ijwxkrxo.PlacePin?>,
          _isc.getType<_iywgmtus.PreventionMeasure?>,
          _isc.getType<_is0gibxe.RouteCache?>,
          _isc.getType<_igxyegjv.SavedDiscovery?>,
          _isc.getType<_ihmvrf9q.Story?>,
          _isc.getType<_imo62csj.TimelineEvent?>,
          _isc.getType<_i0nzmjxv.UserCollection?>,
          _isc.getType<_ir7b3ypq.UserProgress?>,
          _isc.getType<_i7le4acr.UserRole?>,
          _isc.getType<List<_iywgmtus.PreventionMeasure>>,
          _isc.getType<List<_i2azdom1.DamageReport>>,
          _isc.getType<List<_iaectga8.HistoricalAsset>>,
          _isc.getType<List<_imfb0y1q.AuditLog>>,
          _isc.getType<List<_imodegmr.EmergencyServiceDto>>,
          _isc.getType<List<_icxm230u.GuideCitationDto>>,
          _isc.getType<List<_icn1jmmt.JourneyStopDetailDto>>,
          _isc.getType<List<_ieefy279.Memory>>,
          _isc.getType<List<_ijwxkrxo.PlacePin>>,
          _isc.getType<List<_ioww7eg8.PlaceSummaryDto>>,
          _isc.getType<List<_ihmvrf9q.Story>>,
          _isc.getType<List<_imo62csj.TimelineEvent>>,
          _isc.getType<List<_idr67kae.HiddenDetail>>,
          _isc.getType<List<_i9eix74t.VisitorAdvisoryDto>>,
          _isc.getType<List<double>>,
          _isc.getType<List<_ioluw0qv.RouteStepDto>>,
          _isc.getType<List<_ikuxgq58.WalkPlanStopDto>>,
          _isc.getType<List<_igbo8an3.UserCollection>>,
          _isc.getType<List<_inoa5cib.SavedDiscovery>>,
          _isc.getType<List<_ivlm7sg8.ConditionRecord>>,
          _isc.getType<List<_isk48ico.PreventionMeasure>>,
          _isc.getType<List<_isno1qla.VisitorAdvisoryDto>>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_i6v5r33w.EmergencyNumberDto>>,
          _isc.getType<List<_ijstitvb.GuideSuggestedQuestionDto>>,
          _isc.getType<List<_i56mbay1.Journey>>,
          _isc.getType<List<_i0wmg71a.MapMarkerDto>>,
          _isc.getType<List<_i037hwwb.RecommendationDto>>,
          _isc.getType<List<_iaioxyc3.HistoricalAsset>>,
          _isc.getType<List<_iraxcl23.DamageReport>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AppApiException',
          'AuthorityDashboardDto',
          'DailyTimeCapsuleDto',
          'EmergencyNumberDto',
          'EmergencyResponseDto',
          'EmergencyServiceDto',
          'GuideAnswerDto',
          'GuideCitationDto',
          'GuideSuggestedQuestionDto',
          'AppHealthStatus',
          'JourneyDetailDto',
          'JourneyStopDetailDto',
          'MapMarkerDto',
          'ModerationQueueDto',
          'PaginatedAuditLogsDto',
          'PaginatedDamageReportsDto',
          'PaginatedMemoriesDto',
          'PaginatedPinsDto',
          'PaginatedPlacesDto',
          'PaginatedStoriesDto',
          'PlaceBundleDto',
          'PlaceExportDto',
          'PlaceSummaryDto',
          'ProfileSummaryDto',
          'RecommendationDto',
          'RouteResultDto',
          'RouteStepDto',
          'VisitorAdvisoryDto',
          'WalkPlanDto',
          'WalkPlanStopDto',
          'ApiErrorCode',
          'AppRole',
          'AssetBadge',
          'AttributionPreference',
          'ConditionStatus',
          'DamageCategory',
          'DamageReportStatus',
          'ModerationStatus',
          'PlacePinSourceType',
          'PreventionCategory',
          'PreventionPriority',
          'PreventionStatus',
          'ReviewState',
          'StoryCategory',
          'TargetEntityType',
          'VerificationLabel',
          'Greeting',
          'AuditLog',
          'ConditionRecord',
          'ContentReport',
          'DamageReport',
          'EmergencyCache',
          'GuideCache',
          'GuideFeedback',
          'HiddenDetail',
          'HistoricalAsset',
          'Journey',
          'JourneyStop',
          'Memory',
          'Place',
          'PlacePin',
          'PreventionMeasure',
          'RouteCache',
          'SavedDiscovery',
          'Story',
          'TimelineEvent',
          'UserCollection',
          'UserProgress',
          'UserRole',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iozummgq.AppApiException) {
      return _iozummgq.AppApiException.fromJson(data) as T;
    }
    if (t == _i9xopksi.AuthorityDashboardDto) {
      return _i9xopksi.AuthorityDashboardDto.fromJson(data) as T;
    }
    if (t == _iwjl52kc.DailyTimeCapsuleDto) {
      return _iwjl52kc.DailyTimeCapsuleDto.fromJson(data) as T;
    }
    if (t == _ir5nartv.EmergencyNumberDto) {
      return _ir5nartv.EmergencyNumberDto.fromJson(data) as T;
    }
    if (t == _ie09mst2.EmergencyResponseDto) {
      return _ie09mst2.EmergencyResponseDto.fromJson(data) as T;
    }
    if (t == _imodegmr.EmergencyServiceDto) {
      return _imodegmr.EmergencyServiceDto.fromJson(data) as T;
    }
    if (t == _inv2720c.GuideAnswerDto) {
      return _inv2720c.GuideAnswerDto.fromJson(data) as T;
    }
    if (t == _icxm230u.GuideCitationDto) {
      return _icxm230u.GuideCitationDto.fromJson(data) as T;
    }
    if (t == _is9c06mn.GuideSuggestedQuestionDto) {
      return _is9c06mn.GuideSuggestedQuestionDto.fromJson(data) as T;
    }
    if (t == _imp8uwqw.AppHealthStatus) {
      return _imp8uwqw.AppHealthStatus.fromJson(data) as T;
    }
    if (t == _ipw7g88t.JourneyDetailDto) {
      return _ipw7g88t.JourneyDetailDto.fromJson(data) as T;
    }
    if (t == _icn1jmmt.JourneyStopDetailDto) {
      return _icn1jmmt.JourneyStopDetailDto.fromJson(data) as T;
    }
    if (t == _it6u88my.MapMarkerDto) {
      return _it6u88my.MapMarkerDto.fromJson(data) as T;
    }
    if (t == _i498ccmi.ModerationQueueDto) {
      return _i498ccmi.ModerationQueueDto.fromJson(data) as T;
    }
    if (t == _idodmckl.PaginatedAuditLogsDto) {
      return _idodmckl.PaginatedAuditLogsDto.fromJson(data) as T;
    }
    if (t == _isp17ko8.PaginatedDamageReportsDto) {
      return _isp17ko8.PaginatedDamageReportsDto.fromJson(data) as T;
    }
    if (t == _iio15rld.PaginatedMemoriesDto) {
      return _iio15rld.PaginatedMemoriesDto.fromJson(data) as T;
    }
    if (t == _ice5pery.PaginatedPinsDto) {
      return _ice5pery.PaginatedPinsDto.fromJson(data) as T;
    }
    if (t == _i1tzcg7m.PaginatedPlacesDto) {
      return _i1tzcg7m.PaginatedPlacesDto.fromJson(data) as T;
    }
    if (t == _iepxyo1w.PaginatedStoriesDto) {
      return _iepxyo1w.PaginatedStoriesDto.fromJson(data) as T;
    }
    if (t == _irkm3onr.PlaceBundleDto) {
      return _irkm3onr.PlaceBundleDto.fromJson(data) as T;
    }
    if (t == _ioc6dgn0.PlaceExportDto) {
      return _ioc6dgn0.PlaceExportDto.fromJson(data) as T;
    }
    if (t == _ioww7eg8.PlaceSummaryDto) {
      return _ioww7eg8.PlaceSummaryDto.fromJson(data) as T;
    }
    if (t == _i9e9yx8l.ProfileSummaryDto) {
      return _i9e9yx8l.ProfileSummaryDto.fromJson(data) as T;
    }
    if (t == _ik3m8fsl.RecommendationDto) {
      return _ik3m8fsl.RecommendationDto.fromJson(data) as T;
    }
    if (t == _igs7gufu.RouteResultDto) {
      return _igs7gufu.RouteResultDto.fromJson(data) as T;
    }
    if (t == _ioluw0qv.RouteStepDto) {
      return _ioluw0qv.RouteStepDto.fromJson(data) as T;
    }
    if (t == _i9eix74t.VisitorAdvisoryDto) {
      return _i9eix74t.VisitorAdvisoryDto.fromJson(data) as T;
    }
    if (t == _iqungok8.WalkPlanDto) {
      return _iqungok8.WalkPlanDto.fromJson(data) as T;
    }
    if (t == _ikuxgq58.WalkPlanStopDto) {
      return _ikuxgq58.WalkPlanStopDto.fromJson(data) as T;
    }
    if (t == _i0uidva9.ApiErrorCode) {
      return _i0uidva9.ApiErrorCode.fromJson(data) as T;
    }
    if (t == _icedqyjm.AppRole) {
      return _icedqyjm.AppRole.fromJson(data) as T;
    }
    if (t == _iianiiiy.AssetBadge) {
      return _iianiiiy.AssetBadge.fromJson(data) as T;
    }
    if (t == _ii5fhxiw.AttributionPreference) {
      return _ii5fhxiw.AttributionPreference.fromJson(data) as T;
    }
    if (t == _i6ozd5uq.ConditionStatus) {
      return _i6ozd5uq.ConditionStatus.fromJson(data) as T;
    }
    if (t == _i5nswlkh.DamageCategory) {
      return _i5nswlkh.DamageCategory.fromJson(data) as T;
    }
    if (t == _iq9mzczl.DamageReportStatus) {
      return _iq9mzczl.DamageReportStatus.fromJson(data) as T;
    }
    if (t == _igxvlnc5.ModerationStatus) {
      return _igxvlnc5.ModerationStatus.fromJson(data) as T;
    }
    if (t == _if10mmcg.PlacePinSourceType) {
      return _if10mmcg.PlacePinSourceType.fromJson(data) as T;
    }
    if (t == _idvano6b.PreventionCategory) {
      return _idvano6b.PreventionCategory.fromJson(data) as T;
    }
    if (t == _i1bao2ml.PreventionPriority) {
      return _i1bao2ml.PreventionPriority.fromJson(data) as T;
    }
    if (t == _ivivihop.PreventionStatus) {
      return _ivivihop.PreventionStatus.fromJson(data) as T;
    }
    if (t == _iv6c548p.ReviewState) {
      return _iv6c548p.ReviewState.fromJson(data) as T;
    }
    if (t == _ibqzf7ds.StoryCategory) {
      return _ibqzf7ds.StoryCategory.fromJson(data) as T;
    }
    if (t == _iqlmbqza.TargetEntityType) {
      return _iqlmbqza.TargetEntityType.fromJson(data) as T;
    }
    if (t == _i3frisak.VerificationLabel) {
      return _i3frisak.VerificationLabel.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _imfb0y1q.AuditLog) {
      return _imfb0y1q.AuditLog.fromJson(data) as T;
    }
    if (t == _iy2jy1vk.ConditionRecord) {
      return _iy2jy1vk.ConditionRecord.fromJson(data) as T;
    }
    if (t == _ichf36e1.ContentReport) {
      return _ichf36e1.ContentReport.fromJson(data) as T;
    }
    if (t == _i2azdom1.DamageReport) {
      return _i2azdom1.DamageReport.fromJson(data) as T;
    }
    if (t == _ipinsuq7.EmergencyCache) {
      return _ipinsuq7.EmergencyCache.fromJson(data) as T;
    }
    if (t == _id1n21x0.GuideCache) {
      return _id1n21x0.GuideCache.fromJson(data) as T;
    }
    if (t == _igk98yeg.GuideFeedback) {
      return _igk98yeg.GuideFeedback.fromJson(data) as T;
    }
    if (t == _idr67kae.HiddenDetail) {
      return _idr67kae.HiddenDetail.fromJson(data) as T;
    }
    if (t == _iaectga8.HistoricalAsset) {
      return _iaectga8.HistoricalAsset.fromJson(data) as T;
    }
    if (t == _i8smivnw.Journey) {
      return _i8smivnw.Journey.fromJson(data) as T;
    }
    if (t == _i3wn25uj.JourneyStop) {
      return _i3wn25uj.JourneyStop.fromJson(data) as T;
    }
    if (t == _ieefy279.Memory) {
      return _ieefy279.Memory.fromJson(data) as T;
    }
    if (t == _i8ycvrjn.Place) {
      return _i8ycvrjn.Place.fromJson(data) as T;
    }
    if (t == _ijwxkrxo.PlacePin) {
      return _ijwxkrxo.PlacePin.fromJson(data) as T;
    }
    if (t == _iywgmtus.PreventionMeasure) {
      return _iywgmtus.PreventionMeasure.fromJson(data) as T;
    }
    if (t == _is0gibxe.RouteCache) {
      return _is0gibxe.RouteCache.fromJson(data) as T;
    }
    if (t == _igxyegjv.SavedDiscovery) {
      return _igxyegjv.SavedDiscovery.fromJson(data) as T;
    }
    if (t == _ihmvrf9q.Story) {
      return _ihmvrf9q.Story.fromJson(data) as T;
    }
    if (t == _imo62csj.TimelineEvent) {
      return _imo62csj.TimelineEvent.fromJson(data) as T;
    }
    if (t == _i0nzmjxv.UserCollection) {
      return _i0nzmjxv.UserCollection.fromJson(data) as T;
    }
    if (t == _ir7b3ypq.UserProgress) {
      return _ir7b3ypq.UserProgress.fromJson(data) as T;
    }
    if (t == _i7le4acr.UserRole) {
      return _i7le4acr.UserRole.fromJson(data) as T;
    }
    if (t == _isc.getType<_iozummgq.AppApiException?>()) {
      return (data != null ? _iozummgq.AppApiException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9xopksi.AuthorityDashboardDto?>()) {
      return (data != null
              ? _i9xopksi.AuthorityDashboardDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwjl52kc.DailyTimeCapsuleDto?>()) {
      return (data != null
              ? _iwjl52kc.DailyTimeCapsuleDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ir5nartv.EmergencyNumberDto?>()) {
      return (data != null ? _ir5nartv.EmergencyNumberDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie09mst2.EmergencyResponseDto?>()) {
      return (data != null
              ? _ie09mst2.EmergencyResponseDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imodegmr.EmergencyServiceDto?>()) {
      return (data != null
              ? _imodegmr.EmergencyServiceDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_inv2720c.GuideAnswerDto?>()) {
      return (data != null ? _inv2720c.GuideAnswerDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icxm230u.GuideCitationDto?>()) {
      return (data != null ? _icxm230u.GuideCitationDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_is9c06mn.GuideSuggestedQuestionDto?>()) {
      return (data != null
              ? _is9c06mn.GuideSuggestedQuestionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imp8uwqw.AppHealthStatus?>()) {
      return (data != null ? _imp8uwqw.AppHealthStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipw7g88t.JourneyDetailDto?>()) {
      return (data != null ? _ipw7g88t.JourneyDetailDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icn1jmmt.JourneyStopDetailDto?>()) {
      return (data != null
              ? _icn1jmmt.JourneyStopDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_it6u88my.MapMarkerDto?>()) {
      return (data != null ? _it6u88my.MapMarkerDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i498ccmi.ModerationQueueDto?>()) {
      return (data != null ? _i498ccmi.ModerationQueueDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idodmckl.PaginatedAuditLogsDto?>()) {
      return (data != null
              ? _idodmckl.PaginatedAuditLogsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isp17ko8.PaginatedDamageReportsDto?>()) {
      return (data != null
              ? _isp17ko8.PaginatedDamageReportsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iio15rld.PaginatedMemoriesDto?>()) {
      return (data != null
              ? _iio15rld.PaginatedMemoriesDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ice5pery.PaginatedPinsDto?>()) {
      return (data != null ? _ice5pery.PaginatedPinsDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1tzcg7m.PaginatedPlacesDto?>()) {
      return (data != null ? _i1tzcg7m.PaginatedPlacesDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iepxyo1w.PaginatedStoriesDto?>()) {
      return (data != null
              ? _iepxyo1w.PaginatedStoriesDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irkm3onr.PlaceBundleDto?>()) {
      return (data != null ? _irkm3onr.PlaceBundleDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ioc6dgn0.PlaceExportDto?>()) {
      return (data != null ? _ioc6dgn0.PlaceExportDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ioww7eg8.PlaceSummaryDto?>()) {
      return (data != null ? _ioww7eg8.PlaceSummaryDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9e9yx8l.ProfileSummaryDto?>()) {
      return (data != null ? _i9e9yx8l.ProfileSummaryDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ik3m8fsl.RecommendationDto?>()) {
      return (data != null ? _ik3m8fsl.RecommendationDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igs7gufu.RouteResultDto?>()) {
      return (data != null ? _igs7gufu.RouteResultDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ioluw0qv.RouteStepDto?>()) {
      return (data != null ? _ioluw0qv.RouteStepDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9eix74t.VisitorAdvisoryDto?>()) {
      return (data != null ? _i9eix74t.VisitorAdvisoryDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqungok8.WalkPlanDto?>()) {
      return (data != null ? _iqungok8.WalkPlanDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikuxgq58.WalkPlanStopDto?>()) {
      return (data != null ? _ikuxgq58.WalkPlanStopDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0uidva9.ApiErrorCode?>()) {
      return (data != null ? _i0uidva9.ApiErrorCode.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icedqyjm.AppRole?>()) {
      return (data != null ? _icedqyjm.AppRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iianiiiy.AssetBadge?>()) {
      return (data != null ? _iianiiiy.AssetBadge.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii5fhxiw.AttributionPreference?>()) {
      return (data != null
              ? _ii5fhxiw.AttributionPreference.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6ozd5uq.ConditionStatus?>()) {
      return (data != null ? _i6ozd5uq.ConditionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i5nswlkh.DamageCategory?>()) {
      return (data != null ? _i5nswlkh.DamageCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq9mzczl.DamageReportStatus?>()) {
      return (data != null ? _iq9mzczl.DamageReportStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igxvlnc5.ModerationStatus?>()) {
      return (data != null ? _igxvlnc5.ModerationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_if10mmcg.PlacePinSourceType?>()) {
      return (data != null ? _if10mmcg.PlacePinSourceType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idvano6b.PreventionCategory?>()) {
      return (data != null ? _idvano6b.PreventionCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1bao2ml.PreventionPriority?>()) {
      return (data != null ? _i1bao2ml.PreventionPriority.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivivihop.PreventionStatus?>()) {
      return (data != null ? _ivivihop.PreventionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iv6c548p.ReviewState?>()) {
      return (data != null ? _iv6c548p.ReviewState.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibqzf7ds.StoryCategory?>()) {
      return (data != null ? _ibqzf7ds.StoryCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqlmbqza.TargetEntityType?>()) {
      return (data != null ? _iqlmbqza.TargetEntityType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3frisak.VerificationLabel?>()) {
      return (data != null ? _i3frisak.VerificationLabel.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imfb0y1q.AuditLog?>()) {
      return (data != null ? _imfb0y1q.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy2jy1vk.ConditionRecord?>()) {
      return (data != null ? _iy2jy1vk.ConditionRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ichf36e1.ContentReport?>()) {
      return (data != null ? _ichf36e1.ContentReport.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2azdom1.DamageReport?>()) {
      return (data != null ? _i2azdom1.DamageReport.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipinsuq7.EmergencyCache?>()) {
      return (data != null ? _ipinsuq7.EmergencyCache.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_id1n21x0.GuideCache?>()) {
      return (data != null ? _id1n21x0.GuideCache.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igk98yeg.GuideFeedback?>()) {
      return (data != null ? _igk98yeg.GuideFeedback.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idr67kae.HiddenDetail?>()) {
      return (data != null ? _idr67kae.HiddenDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iaectga8.HistoricalAsset?>()) {
      return (data != null ? _iaectga8.HistoricalAsset.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8smivnw.Journey?>()) {
      return (data != null ? _i8smivnw.Journey.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3wn25uj.JourneyStop?>()) {
      return (data != null ? _i3wn25uj.JourneyStop.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ieefy279.Memory?>()) {
      return (data != null ? _ieefy279.Memory.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8ycvrjn.Place?>()) {
      return (data != null ? _i8ycvrjn.Place.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijwxkrxo.PlacePin?>()) {
      return (data != null ? _ijwxkrxo.PlacePin.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iywgmtus.PreventionMeasure?>()) {
      return (data != null ? _iywgmtus.PreventionMeasure.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_is0gibxe.RouteCache?>()) {
      return (data != null ? _is0gibxe.RouteCache.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igxyegjv.SavedDiscovery?>()) {
      return (data != null ? _igxyegjv.SavedDiscovery.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihmvrf9q.Story?>()) {
      return (data != null ? _ihmvrf9q.Story.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imo62csj.TimelineEvent?>()) {
      return (data != null ? _imo62csj.TimelineEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0nzmjxv.UserCollection?>()) {
      return (data != null ? _i0nzmjxv.UserCollection.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir7b3ypq.UserProgress?>()) {
      return (data != null ? _ir7b3ypq.UserProgress.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7le4acr.UserRole?>()) {
      return (data != null ? _i7le4acr.UserRole.fromJson(data) : null) as T;
    }
    if (t == List<_iywgmtus.PreventionMeasure>) {
      return (data as List)
              .map((e) => deserialize<_iywgmtus.PreventionMeasure>(e))
              .toList()
          as T;
    }
    if (t == List<_i2azdom1.DamageReport>) {
      return (data as List)
              .map((e) => deserialize<_i2azdom1.DamageReport>(e))
              .toList()
          as T;
    }
    if (t == List<_iaectga8.HistoricalAsset>) {
      return (data as List)
              .map((e) => deserialize<_iaectga8.HistoricalAsset>(e))
              .toList()
          as T;
    }
    if (t == List<_imfb0y1q.AuditLog>) {
      return (data as List)
              .map((e) => deserialize<_imfb0y1q.AuditLog>(e))
              .toList()
          as T;
    }
    if (t == List<_imodegmr.EmergencyServiceDto>) {
      return (data as List)
              .map((e) => deserialize<_imodegmr.EmergencyServiceDto>(e))
              .toList()
          as T;
    }
    if (t == List<_icxm230u.GuideCitationDto>) {
      return (data as List)
              .map((e) => deserialize<_icxm230u.GuideCitationDto>(e))
              .toList()
          as T;
    }
    if (t == List<_icn1jmmt.JourneyStopDetailDto>) {
      return (data as List)
              .map((e) => deserialize<_icn1jmmt.JourneyStopDetailDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ieefy279.Memory>) {
      return (data as List)
              .map((e) => deserialize<_ieefy279.Memory>(e))
              .toList()
          as T;
    }
    if (t == List<_ijwxkrxo.PlacePin>) {
      return (data as List)
              .map((e) => deserialize<_ijwxkrxo.PlacePin>(e))
              .toList()
          as T;
    }
    if (t == List<_ioww7eg8.PlaceSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ioww7eg8.PlaceSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ihmvrf9q.Story>) {
      return (data as List).map((e) => deserialize<_ihmvrf9q.Story>(e)).toList()
          as T;
    }
    if (t == List<_imo62csj.TimelineEvent>) {
      return (data as List)
              .map((e) => deserialize<_imo62csj.TimelineEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_idr67kae.HiddenDetail>) {
      return (data as List)
              .map((e) => deserialize<_idr67kae.HiddenDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_i9eix74t.VisitorAdvisoryDto>) {
      return (data as List)
              .map((e) => deserialize<_i9eix74t.VisitorAdvisoryDto>(e))
              .toList()
          as T;
    }
    if (t == List<double>) {
      return (data as List).map((e) => deserialize<double>(e)).toList() as T;
    }
    if (t == List<_ioluw0qv.RouteStepDto>) {
      return (data as List)
              .map((e) => deserialize<_ioluw0qv.RouteStepDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ikuxgq58.WalkPlanStopDto>) {
      return (data as List)
              .map((e) => deserialize<_ikuxgq58.WalkPlanStopDto>(e))
              .toList()
          as T;
    }
    if (t == List<_igbo8an3.UserCollection>) {
      return (data as List)
              .map((e) => deserialize<_igbo8an3.UserCollection>(e))
              .toList()
          as T;
    }
    if (t == List<_inoa5cib.SavedDiscovery>) {
      return (data as List)
              .map((e) => deserialize<_inoa5cib.SavedDiscovery>(e))
              .toList()
          as T;
    }
    if (t == List<_ivlm7sg8.ConditionRecord>) {
      return (data as List)
              .map((e) => deserialize<_ivlm7sg8.ConditionRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_isk48ico.PreventionMeasure>) {
      return (data as List)
              .map((e) => deserialize<_isk48ico.PreventionMeasure>(e))
              .toList()
          as T;
    }
    if (t == List<_isno1qla.VisitorAdvisoryDto>) {
      return (data as List)
              .map((e) => deserialize<_isno1qla.VisitorAdvisoryDto>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i6v5r33w.EmergencyNumberDto>) {
      return (data as List)
              .map((e) => deserialize<_i6v5r33w.EmergencyNumberDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ijstitvb.GuideSuggestedQuestionDto>) {
      return (data as List)
              .map((e) => deserialize<_ijstitvb.GuideSuggestedQuestionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i56mbay1.Journey>) {
      return (data as List)
              .map((e) => deserialize<_i56mbay1.Journey>(e))
              .toList()
          as T;
    }
    if (t == List<_i0wmg71a.MapMarkerDto>) {
      return (data as List)
              .map((e) => deserialize<_i0wmg71a.MapMarkerDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i037hwwb.RecommendationDto>) {
      return (data as List)
              .map((e) => deserialize<_i037hwwb.RecommendationDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iaioxyc3.HistoricalAsset>) {
      return (data as List)
              .map((e) => deserialize<_iaioxyc3.HistoricalAsset>(e))
              .toList()
          as T;
    }
    if (t == List<_iraxcl23.DamageReport>) {
      return (data as List)
              .map((e) => deserialize<_iraxcl23.DamageReport>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iozummgq.AppApiException => 'AppApiException',
      _i9xopksi.AuthorityDashboardDto => 'AuthorityDashboardDto',
      _iwjl52kc.DailyTimeCapsuleDto => 'DailyTimeCapsuleDto',
      _ir5nartv.EmergencyNumberDto => 'EmergencyNumberDto',
      _ie09mst2.EmergencyResponseDto => 'EmergencyResponseDto',
      _imodegmr.EmergencyServiceDto => 'EmergencyServiceDto',
      _inv2720c.GuideAnswerDto => 'GuideAnswerDto',
      _icxm230u.GuideCitationDto => 'GuideCitationDto',
      _is9c06mn.GuideSuggestedQuestionDto => 'GuideSuggestedQuestionDto',
      _imp8uwqw.AppHealthStatus => 'AppHealthStatus',
      _ipw7g88t.JourneyDetailDto => 'JourneyDetailDto',
      _icn1jmmt.JourneyStopDetailDto => 'JourneyStopDetailDto',
      _it6u88my.MapMarkerDto => 'MapMarkerDto',
      _i498ccmi.ModerationQueueDto => 'ModerationQueueDto',
      _idodmckl.PaginatedAuditLogsDto => 'PaginatedAuditLogsDto',
      _isp17ko8.PaginatedDamageReportsDto => 'PaginatedDamageReportsDto',
      _iio15rld.PaginatedMemoriesDto => 'PaginatedMemoriesDto',
      _ice5pery.PaginatedPinsDto => 'PaginatedPinsDto',
      _i1tzcg7m.PaginatedPlacesDto => 'PaginatedPlacesDto',
      _iepxyo1w.PaginatedStoriesDto => 'PaginatedStoriesDto',
      _irkm3onr.PlaceBundleDto => 'PlaceBundleDto',
      _ioc6dgn0.PlaceExportDto => 'PlaceExportDto',
      _ioww7eg8.PlaceSummaryDto => 'PlaceSummaryDto',
      _i9e9yx8l.ProfileSummaryDto => 'ProfileSummaryDto',
      _ik3m8fsl.RecommendationDto => 'RecommendationDto',
      _igs7gufu.RouteResultDto => 'RouteResultDto',
      _ioluw0qv.RouteStepDto => 'RouteStepDto',
      _i9eix74t.VisitorAdvisoryDto => 'VisitorAdvisoryDto',
      _iqungok8.WalkPlanDto => 'WalkPlanDto',
      _ikuxgq58.WalkPlanStopDto => 'WalkPlanStopDto',
      _i0uidva9.ApiErrorCode => 'ApiErrorCode',
      _icedqyjm.AppRole => 'AppRole',
      _iianiiiy.AssetBadge => 'AssetBadge',
      _ii5fhxiw.AttributionPreference => 'AttributionPreference',
      _i6ozd5uq.ConditionStatus => 'ConditionStatus',
      _i5nswlkh.DamageCategory => 'DamageCategory',
      _iq9mzczl.DamageReportStatus => 'DamageReportStatus',
      _igxvlnc5.ModerationStatus => 'ModerationStatus',
      _if10mmcg.PlacePinSourceType => 'PlacePinSourceType',
      _idvano6b.PreventionCategory => 'PreventionCategory',
      _i1bao2ml.PreventionPriority => 'PreventionPriority',
      _ivivihop.PreventionStatus => 'PreventionStatus',
      _iv6c548p.ReviewState => 'ReviewState',
      _ibqzf7ds.StoryCategory => 'StoryCategory',
      _iqlmbqza.TargetEntityType => 'TargetEntityType',
      _i3frisak.VerificationLabel => 'VerificationLabel',
      _izw8z7ou.Greeting => 'Greeting',
      _imfb0y1q.AuditLog => 'AuditLog',
      _iy2jy1vk.ConditionRecord => 'ConditionRecord',
      _ichf36e1.ContentReport => 'ContentReport',
      _i2azdom1.DamageReport => 'DamageReport',
      _ipinsuq7.EmergencyCache => 'EmergencyCache',
      _id1n21x0.GuideCache => 'GuideCache',
      _igk98yeg.GuideFeedback => 'GuideFeedback',
      _idr67kae.HiddenDetail => 'HiddenDetail',
      _iaectga8.HistoricalAsset => 'HistoricalAsset',
      _i8smivnw.Journey => 'Journey',
      _i3wn25uj.JourneyStop => 'JourneyStop',
      _ieefy279.Memory => 'Memory',
      _i8ycvrjn.Place => 'Place',
      _ijwxkrxo.PlacePin => 'PlacePin',
      _iywgmtus.PreventionMeasure => 'PreventionMeasure',
      _is0gibxe.RouteCache => 'RouteCache',
      _igxyegjv.SavedDiscovery => 'SavedDiscovery',
      _ihmvrf9q.Story => 'Story',
      _imo62csj.TimelineEvent => 'TimelineEvent',
      _i0nzmjxv.UserCollection => 'UserCollection',
      _ir7b3ypq.UserProgress => 'UserProgress',
      _i7le4acr.UserRole => 'UserRole',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('yget001.', '');
    }

    switch (data) {
      case _iozummgq.AppApiException():
        return 'AppApiException';
      case _i9xopksi.AuthorityDashboardDto():
        return 'AuthorityDashboardDto';
      case _iwjl52kc.DailyTimeCapsuleDto():
        return 'DailyTimeCapsuleDto';
      case _ir5nartv.EmergencyNumberDto():
        return 'EmergencyNumberDto';
      case _ie09mst2.EmergencyResponseDto():
        return 'EmergencyResponseDto';
      case _imodegmr.EmergencyServiceDto():
        return 'EmergencyServiceDto';
      case _inv2720c.GuideAnswerDto():
        return 'GuideAnswerDto';
      case _icxm230u.GuideCitationDto():
        return 'GuideCitationDto';
      case _is9c06mn.GuideSuggestedQuestionDto():
        return 'GuideSuggestedQuestionDto';
      case _imp8uwqw.AppHealthStatus():
        return 'AppHealthStatus';
      case _ipw7g88t.JourneyDetailDto():
        return 'JourneyDetailDto';
      case _icn1jmmt.JourneyStopDetailDto():
        return 'JourneyStopDetailDto';
      case _it6u88my.MapMarkerDto():
        return 'MapMarkerDto';
      case _i498ccmi.ModerationQueueDto():
        return 'ModerationQueueDto';
      case _idodmckl.PaginatedAuditLogsDto():
        return 'PaginatedAuditLogsDto';
      case _isp17ko8.PaginatedDamageReportsDto():
        return 'PaginatedDamageReportsDto';
      case _iio15rld.PaginatedMemoriesDto():
        return 'PaginatedMemoriesDto';
      case _ice5pery.PaginatedPinsDto():
        return 'PaginatedPinsDto';
      case _i1tzcg7m.PaginatedPlacesDto():
        return 'PaginatedPlacesDto';
      case _iepxyo1w.PaginatedStoriesDto():
        return 'PaginatedStoriesDto';
      case _irkm3onr.PlaceBundleDto():
        return 'PlaceBundleDto';
      case _ioc6dgn0.PlaceExportDto():
        return 'PlaceExportDto';
      case _ioww7eg8.PlaceSummaryDto():
        return 'PlaceSummaryDto';
      case _i9e9yx8l.ProfileSummaryDto():
        return 'ProfileSummaryDto';
      case _ik3m8fsl.RecommendationDto():
        return 'RecommendationDto';
      case _igs7gufu.RouteResultDto():
        return 'RouteResultDto';
      case _ioluw0qv.RouteStepDto():
        return 'RouteStepDto';
      case _i9eix74t.VisitorAdvisoryDto():
        return 'VisitorAdvisoryDto';
      case _iqungok8.WalkPlanDto():
        return 'WalkPlanDto';
      case _ikuxgq58.WalkPlanStopDto():
        return 'WalkPlanStopDto';
      case _i0uidva9.ApiErrorCode():
        return 'ApiErrorCode';
      case _icedqyjm.AppRole():
        return 'AppRole';
      case _iianiiiy.AssetBadge():
        return 'AssetBadge';
      case _ii5fhxiw.AttributionPreference():
        return 'AttributionPreference';
      case _i6ozd5uq.ConditionStatus():
        return 'ConditionStatus';
      case _i5nswlkh.DamageCategory():
        return 'DamageCategory';
      case _iq9mzczl.DamageReportStatus():
        return 'DamageReportStatus';
      case _igxvlnc5.ModerationStatus():
        return 'ModerationStatus';
      case _if10mmcg.PlacePinSourceType():
        return 'PlacePinSourceType';
      case _idvano6b.PreventionCategory():
        return 'PreventionCategory';
      case _i1bao2ml.PreventionPriority():
        return 'PreventionPriority';
      case _ivivihop.PreventionStatus():
        return 'PreventionStatus';
      case _iv6c548p.ReviewState():
        return 'ReviewState';
      case _ibqzf7ds.StoryCategory():
        return 'StoryCategory';
      case _iqlmbqza.TargetEntityType():
        return 'TargetEntityType';
      case _i3frisak.VerificationLabel():
        return 'VerificationLabel';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _imfb0y1q.AuditLog():
        return 'AuditLog';
      case _iy2jy1vk.ConditionRecord():
        return 'ConditionRecord';
      case _ichf36e1.ContentReport():
        return 'ContentReport';
      case _i2azdom1.DamageReport():
        return 'DamageReport';
      case _ipinsuq7.EmergencyCache():
        return 'EmergencyCache';
      case _id1n21x0.GuideCache():
        return 'GuideCache';
      case _igk98yeg.GuideFeedback():
        return 'GuideFeedback';
      case _idr67kae.HiddenDetail():
        return 'HiddenDetail';
      case _iaectga8.HistoricalAsset():
        return 'HistoricalAsset';
      case _i8smivnw.Journey():
        return 'Journey';
      case _i3wn25uj.JourneyStop():
        return 'JourneyStop';
      case _ieefy279.Memory():
        return 'Memory';
      case _i8ycvrjn.Place():
        return 'Place';
      case _ijwxkrxo.PlacePin():
        return 'PlacePin';
      case _iywgmtus.PreventionMeasure():
        return 'PreventionMeasure';
      case _is0gibxe.RouteCache():
        return 'RouteCache';
      case _igxyegjv.SavedDiscovery():
        return 'SavedDiscovery';
      case _ihmvrf9q.Story():
        return 'Story';
      case _imo62csj.TimelineEvent():
        return 'TimelineEvent';
      case _i0nzmjxv.UserCollection():
        return 'UserCollection';
      case _ir7b3ypq.UserProgress():
        return 'UserProgress';
      case _i7le4acr.UserRole():
        return 'UserRole';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppApiException') {
      return deserialize<_iozummgq.AppApiException>(data['data']);
    }
    if (dataClassName == 'AuthorityDashboardDto') {
      return deserialize<_i9xopksi.AuthorityDashboardDto>(data['data']);
    }
    if (dataClassName == 'DailyTimeCapsuleDto') {
      return deserialize<_iwjl52kc.DailyTimeCapsuleDto>(data['data']);
    }
    if (dataClassName == 'EmergencyNumberDto') {
      return deserialize<_ir5nartv.EmergencyNumberDto>(data['data']);
    }
    if (dataClassName == 'EmergencyResponseDto') {
      return deserialize<_ie09mst2.EmergencyResponseDto>(data['data']);
    }
    if (dataClassName == 'EmergencyServiceDto') {
      return deserialize<_imodegmr.EmergencyServiceDto>(data['data']);
    }
    if (dataClassName == 'GuideAnswerDto') {
      return deserialize<_inv2720c.GuideAnswerDto>(data['data']);
    }
    if (dataClassName == 'GuideCitationDto') {
      return deserialize<_icxm230u.GuideCitationDto>(data['data']);
    }
    if (dataClassName == 'GuideSuggestedQuestionDto') {
      return deserialize<_is9c06mn.GuideSuggestedQuestionDto>(data['data']);
    }
    if (dataClassName == 'AppHealthStatus') {
      return deserialize<_imp8uwqw.AppHealthStatus>(data['data']);
    }
    if (dataClassName == 'JourneyDetailDto') {
      return deserialize<_ipw7g88t.JourneyDetailDto>(data['data']);
    }
    if (dataClassName == 'JourneyStopDetailDto') {
      return deserialize<_icn1jmmt.JourneyStopDetailDto>(data['data']);
    }
    if (dataClassName == 'MapMarkerDto') {
      return deserialize<_it6u88my.MapMarkerDto>(data['data']);
    }
    if (dataClassName == 'ModerationQueueDto') {
      return deserialize<_i498ccmi.ModerationQueueDto>(data['data']);
    }
    if (dataClassName == 'PaginatedAuditLogsDto') {
      return deserialize<_idodmckl.PaginatedAuditLogsDto>(data['data']);
    }
    if (dataClassName == 'PaginatedDamageReportsDto') {
      return deserialize<_isp17ko8.PaginatedDamageReportsDto>(data['data']);
    }
    if (dataClassName == 'PaginatedMemoriesDto') {
      return deserialize<_iio15rld.PaginatedMemoriesDto>(data['data']);
    }
    if (dataClassName == 'PaginatedPinsDto') {
      return deserialize<_ice5pery.PaginatedPinsDto>(data['data']);
    }
    if (dataClassName == 'PaginatedPlacesDto') {
      return deserialize<_i1tzcg7m.PaginatedPlacesDto>(data['data']);
    }
    if (dataClassName == 'PaginatedStoriesDto') {
      return deserialize<_iepxyo1w.PaginatedStoriesDto>(data['data']);
    }
    if (dataClassName == 'PlaceBundleDto') {
      return deserialize<_irkm3onr.PlaceBundleDto>(data['data']);
    }
    if (dataClassName == 'PlaceExportDto') {
      return deserialize<_ioc6dgn0.PlaceExportDto>(data['data']);
    }
    if (dataClassName == 'PlaceSummaryDto') {
      return deserialize<_ioww7eg8.PlaceSummaryDto>(data['data']);
    }
    if (dataClassName == 'ProfileSummaryDto') {
      return deserialize<_i9e9yx8l.ProfileSummaryDto>(data['data']);
    }
    if (dataClassName == 'RecommendationDto') {
      return deserialize<_ik3m8fsl.RecommendationDto>(data['data']);
    }
    if (dataClassName == 'RouteResultDto') {
      return deserialize<_igs7gufu.RouteResultDto>(data['data']);
    }
    if (dataClassName == 'RouteStepDto') {
      return deserialize<_ioluw0qv.RouteStepDto>(data['data']);
    }
    if (dataClassName == 'VisitorAdvisoryDto') {
      return deserialize<_i9eix74t.VisitorAdvisoryDto>(data['data']);
    }
    if (dataClassName == 'WalkPlanDto') {
      return deserialize<_iqungok8.WalkPlanDto>(data['data']);
    }
    if (dataClassName == 'WalkPlanStopDto') {
      return deserialize<_ikuxgq58.WalkPlanStopDto>(data['data']);
    }
    if (dataClassName == 'ApiErrorCode') {
      return deserialize<_i0uidva9.ApiErrorCode>(data['data']);
    }
    if (dataClassName == 'AppRole') {
      return deserialize<_icedqyjm.AppRole>(data['data']);
    }
    if (dataClassName == 'AssetBadge') {
      return deserialize<_iianiiiy.AssetBadge>(data['data']);
    }
    if (dataClassName == 'AttributionPreference') {
      return deserialize<_ii5fhxiw.AttributionPreference>(data['data']);
    }
    if (dataClassName == 'ConditionStatus') {
      return deserialize<_i6ozd5uq.ConditionStatus>(data['data']);
    }
    if (dataClassName == 'DamageCategory') {
      return deserialize<_i5nswlkh.DamageCategory>(data['data']);
    }
    if (dataClassName == 'DamageReportStatus') {
      return deserialize<_iq9mzczl.DamageReportStatus>(data['data']);
    }
    if (dataClassName == 'ModerationStatus') {
      return deserialize<_igxvlnc5.ModerationStatus>(data['data']);
    }
    if (dataClassName == 'PlacePinSourceType') {
      return deserialize<_if10mmcg.PlacePinSourceType>(data['data']);
    }
    if (dataClassName == 'PreventionCategory') {
      return deserialize<_idvano6b.PreventionCategory>(data['data']);
    }
    if (dataClassName == 'PreventionPriority') {
      return deserialize<_i1bao2ml.PreventionPriority>(data['data']);
    }
    if (dataClassName == 'PreventionStatus') {
      return deserialize<_ivivihop.PreventionStatus>(data['data']);
    }
    if (dataClassName == 'ReviewState') {
      return deserialize<_iv6c548p.ReviewState>(data['data']);
    }
    if (dataClassName == 'StoryCategory') {
      return deserialize<_ibqzf7ds.StoryCategory>(data['data']);
    }
    if (dataClassName == 'TargetEntityType') {
      return deserialize<_iqlmbqza.TargetEntityType>(data['data']);
    }
    if (dataClassName == 'VerificationLabel') {
      return deserialize<_i3frisak.VerificationLabel>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'AuditLog') {
      return deserialize<_imfb0y1q.AuditLog>(data['data']);
    }
    if (dataClassName == 'ConditionRecord') {
      return deserialize<_iy2jy1vk.ConditionRecord>(data['data']);
    }
    if (dataClassName == 'ContentReport') {
      return deserialize<_ichf36e1.ContentReport>(data['data']);
    }
    if (dataClassName == 'DamageReport') {
      return deserialize<_i2azdom1.DamageReport>(data['data']);
    }
    if (dataClassName == 'EmergencyCache') {
      return deserialize<_ipinsuq7.EmergencyCache>(data['data']);
    }
    if (dataClassName == 'GuideCache') {
      return deserialize<_id1n21x0.GuideCache>(data['data']);
    }
    if (dataClassName == 'GuideFeedback') {
      return deserialize<_igk98yeg.GuideFeedback>(data['data']);
    }
    if (dataClassName == 'HiddenDetail') {
      return deserialize<_idr67kae.HiddenDetail>(data['data']);
    }
    if (dataClassName == 'HistoricalAsset') {
      return deserialize<_iaectga8.HistoricalAsset>(data['data']);
    }
    if (dataClassName == 'Journey') {
      return deserialize<_i8smivnw.Journey>(data['data']);
    }
    if (dataClassName == 'JourneyStop') {
      return deserialize<_i3wn25uj.JourneyStop>(data['data']);
    }
    if (dataClassName == 'Memory') {
      return deserialize<_ieefy279.Memory>(data['data']);
    }
    if (dataClassName == 'Place') {
      return deserialize<_i8ycvrjn.Place>(data['data']);
    }
    if (dataClassName == 'PlacePin') {
      return deserialize<_ijwxkrxo.PlacePin>(data['data']);
    }
    if (dataClassName == 'PreventionMeasure') {
      return deserialize<_iywgmtus.PreventionMeasure>(data['data']);
    }
    if (dataClassName == 'RouteCache') {
      return deserialize<_is0gibxe.RouteCache>(data['data']);
    }
    if (dataClassName == 'SavedDiscovery') {
      return deserialize<_igxyegjv.SavedDiscovery>(data['data']);
    }
    if (dataClassName == 'Story') {
      return deserialize<_ihmvrf9q.Story>(data['data']);
    }
    if (dataClassName == 'TimelineEvent') {
      return deserialize<_imo62csj.TimelineEvent>(data['data']);
    }
    if (dataClassName == 'UserCollection') {
      return deserialize<_i0nzmjxv.UserCollection>(data['data']);
    }
    if (dataClassName == 'UserProgress') {
      return deserialize<_ir7b3ypq.UserProgress>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_i7le4acr.UserRole>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('yget001', this);
    _iacc.Protocol().registerHostProtocol('yget001', this);
  }

  @override
  String getModuleName() => 'yget001';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
