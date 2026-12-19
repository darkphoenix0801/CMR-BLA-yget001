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
import '../dtos/visitor_advisory_dto.dart' as _i05rtzpw;
import '../tables/condition_record.dart' as _ign0ryzo;
import '../tables/hidden_detail.dart' as _il63ld5s;
import '../tables/historical_asset.dart' as _ik2yt89d;
import '../tables/memory.dart' as _i334meri;
import '../tables/place.dart' as _i1bb1x6v;
import '../tables/prevention_measure.dart' as _iykcqjea;
import '../tables/story.dart' as _ipiub17v;
import '../tables/timeline_event.dart' as _ihinr505;

abstract class PlaceBundleDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlaceBundleDto._({
    required this.place,
    this.distanceMeters,
    required this.assets,
    required this.stories,
    required this.timelineEvents,
    required this.hiddenDetails,
    required this.approvedMemories,
    this.conditionRecord,
    required this.preventionMeasures,
    required this.visitorAdvisories,
  });

  factory PlaceBundleDto({
    required _i1bb1x6v.Place place,
    double? distanceMeters,
    required List<_ik2yt89d.HistoricalAsset> assets,
    required List<_ipiub17v.Story> stories,
    required List<_ihinr505.TimelineEvent> timelineEvents,
    required List<_il63ld5s.HiddenDetail> hiddenDetails,
    required List<_i334meri.Memory> approvedMemories,
    _ign0ryzo.ConditionRecord? conditionRecord,
    required List<_iykcqjea.PreventionMeasure> preventionMeasures,
    required List<_i05rtzpw.VisitorAdvisoryDto> visitorAdvisories,
  }) = _PlaceBundleDtoImpl;

  factory PlaceBundleDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaceBundleDto(
      place: _iio4b46s.Protocol().deserialize<_i1bb1x6v.Place>(
        jsonSerialization['place'],
      ),
      distanceMeters: (jsonSerialization['distanceMeters'] as num?)?.toDouble(),
      assets: _iio4b46s.Protocol().deserialize<List<_ik2yt89d.HistoricalAsset>>(
        jsonSerialization['assets'],
      ),
      stories: _iio4b46s.Protocol().deserialize<List<_ipiub17v.Story>>(
        jsonSerialization['stories'],
      ),
      timelineEvents: _iio4b46s.Protocol()
          .deserialize<List<_ihinr505.TimelineEvent>>(
            jsonSerialization['timelineEvents'],
          ),
      hiddenDetails: _iio4b46s.Protocol()
          .deserialize<List<_il63ld5s.HiddenDetail>>(
            jsonSerialization['hiddenDetails'],
          ),
      approvedMemories: _iio4b46s.Protocol()
          .deserialize<List<_i334meri.Memory>>(
            jsonSerialization['approvedMemories'],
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
      visitorAdvisories: _iio4b46s.Protocol()
          .deserialize<List<_i05rtzpw.VisitorAdvisoryDto>>(
            jsonSerialization['visitorAdvisories'],
          ),
    );
  }

  _i1bb1x6v.Place place;

  double? distanceMeters;

  List<_ik2yt89d.HistoricalAsset> assets;

  List<_ipiub17v.Story> stories;

  List<_ihinr505.TimelineEvent> timelineEvents;

  List<_il63ld5s.HiddenDetail> hiddenDetails;

  List<_i334meri.Memory> approvedMemories;

  _ign0ryzo.ConditionRecord? conditionRecord;

  List<_iykcqjea.PreventionMeasure> preventionMeasures;

  List<_i05rtzpw.VisitorAdvisoryDto> visitorAdvisories;

  /// Returns a shallow copy of this [PlaceBundleDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlaceBundleDto copyWith({
    _i1bb1x6v.Place? place,
    double? distanceMeters,
    List<_ik2yt89d.HistoricalAsset>? assets,
    List<_ipiub17v.Story>? stories,
    List<_ihinr505.TimelineEvent>? timelineEvents,
    List<_il63ld5s.HiddenDetail>? hiddenDetails,
    List<_i334meri.Memory>? approvedMemories,
    _ign0ryzo.ConditionRecord? conditionRecord =
        const _UndefinedPlaceBundleDto$conditionRecord(),
    List<_iykcqjea.PreventionMeasure>? preventionMeasures,
    List<_i05rtzpw.VisitorAdvisoryDto>? visitorAdvisories,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaceBundleDto',
      'place': place.toJson(),
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'assets': assets.toJson(valueToJson: (v) => v.toJson()),
      'stories': stories.toJson(valueToJson: (v) => v.toJson()),
      'timelineEvents': timelineEvents.toJson(valueToJson: (v) => v.toJson()),
      'hiddenDetails': hiddenDetails.toJson(valueToJson: (v) => v.toJson()),
      'approvedMemories': approvedMemories.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      if (conditionRecord != null) 'conditionRecord': conditionRecord?.toJson(),
      'preventionMeasures': preventionMeasures.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'visitorAdvisories': visitorAdvisories.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaceBundleDto',
      'place': place.toJsonForProtocol(),
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'assets': assets.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'stories': stories.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'timelineEvents': timelineEvents.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'hiddenDetails': hiddenDetails.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'approvedMemories': approvedMemories.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (conditionRecord != null)
        'conditionRecord': conditionRecord?.toJsonForProtocol(),
      'preventionMeasures': preventionMeasures.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'visitorAdvisories': visitorAdvisories.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedPlaceBundleDto$conditionRecord extends _isc.UndefinedSentinel
    implements _ign0ryzo.ConditionRecord {
  const _UndefinedPlaceBundleDto$conditionRecord();
}

class _PlaceBundleDtoImpl extends PlaceBundleDto {
  _PlaceBundleDtoImpl({
    required _i1bb1x6v.Place place,
    double? distanceMeters,
    required List<_ik2yt89d.HistoricalAsset> assets,
    required List<_ipiub17v.Story> stories,
    required List<_ihinr505.TimelineEvent> timelineEvents,
    required List<_il63ld5s.HiddenDetail> hiddenDetails,
    required List<_i334meri.Memory> approvedMemories,
    _ign0ryzo.ConditionRecord? conditionRecord,
    required List<_iykcqjea.PreventionMeasure> preventionMeasures,
    required List<_i05rtzpw.VisitorAdvisoryDto> visitorAdvisories,
  }) : super._(
         place: place,
         distanceMeters: distanceMeters,
         assets: assets,
         stories: stories,
         timelineEvents: timelineEvents,
         hiddenDetails: hiddenDetails,
         approvedMemories: approvedMemories,
         conditionRecord: conditionRecord,
         preventionMeasures: preventionMeasures,
         visitorAdvisories: visitorAdvisories,
       );

  /// Returns a shallow copy of this [PlaceBundleDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlaceBundleDto copyWith({
    _i1bb1x6v.Place? place,
    Object? distanceMeters = _Undefined,
    List<_ik2yt89d.HistoricalAsset>? assets,
    List<_ipiub17v.Story>? stories,
    List<_ihinr505.TimelineEvent>? timelineEvents,
    List<_il63ld5s.HiddenDetail>? hiddenDetails,
    List<_i334meri.Memory>? approvedMemories,
    _ign0ryzo.ConditionRecord? conditionRecord =
        const _UndefinedPlaceBundleDto$conditionRecord(),
    List<_iykcqjea.PreventionMeasure>? preventionMeasures,
    List<_i05rtzpw.VisitorAdvisoryDto>? visitorAdvisories,
  }) {
    return PlaceBundleDto(
      place: place ?? this.place.copyWith(),
      distanceMeters: distanceMeters is double?
          ? distanceMeters
          : this.distanceMeters,
      assets: assets ?? this.assets.map((e0) => e0.copyWith()).toList(),
      stories: stories ?? this.stories.map((e0) => e0.copyWith()).toList(),
      timelineEvents:
          timelineEvents ??
          this.timelineEvents.map((e0) => e0.copyWith()).toList(),
      hiddenDetails:
          hiddenDetails ??
          this.hiddenDetails.map((e0) => e0.copyWith()).toList(),
      approvedMemories:
          approvedMemories ??
          this.approvedMemories.map((e0) => e0.copyWith()).toList(),
      conditionRecord: conditionRecord is _isc.UndefinedSentinel
          ? this.conditionRecord?.copyWith()
          : conditionRecord,
      preventionMeasures:
          preventionMeasures ??
          this.preventionMeasures.map((e0) => e0.copyWith()).toList(),
      visitorAdvisories:
          visitorAdvisories ??
          this.visitorAdvisories.map((e0) => e0.copyWith()).toList(),
    );
  }
}
