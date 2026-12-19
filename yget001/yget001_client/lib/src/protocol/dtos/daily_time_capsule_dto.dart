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
import '../tables/historical_asset.dart' as _ik2yt89d;
import '../tables/place.dart' as _i1bb1x6v;

abstract class DailyTimeCapsuleDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DailyTimeCapsuleDto._({
    required this.dateLabel,
    required this.place,
    required this.asset,
    required this.teaser,
    required this.sourceAttribution,
  });

  factory DailyTimeCapsuleDto({
    required String dateLabel,
    required _i1bb1x6v.Place place,
    required _ik2yt89d.HistoricalAsset asset,
    required String teaser,
    required String sourceAttribution,
  }) = _DailyTimeCapsuleDtoImpl;

  factory DailyTimeCapsuleDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return DailyTimeCapsuleDto(
      dateLabel: jsonSerialization['dateLabel'] as String,
      place: _iio4b46s.Protocol().deserialize<_i1bb1x6v.Place>(
        jsonSerialization['place'],
      ),
      asset: _iio4b46s.Protocol().deserialize<_ik2yt89d.HistoricalAsset>(
        jsonSerialization['asset'],
      ),
      teaser: jsonSerialization['teaser'] as String,
      sourceAttribution: jsonSerialization['sourceAttribution'] as String,
    );
  }

  String dateLabel;

  _i1bb1x6v.Place place;

  _ik2yt89d.HistoricalAsset asset;

  String teaser;

  String sourceAttribution;

  /// Returns a shallow copy of this [DailyTimeCapsuleDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DailyTimeCapsuleDto copyWith({
    String? dateLabel,
    _i1bb1x6v.Place? place,
    _ik2yt89d.HistoricalAsset? asset,
    String? teaser,
    String? sourceAttribution,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DailyTimeCapsuleDto',
      'dateLabel': dateLabel,
      'place': place.toJson(),
      'asset': asset.toJson(),
      'teaser': teaser,
      'sourceAttribution': sourceAttribution,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DailyTimeCapsuleDto',
      'dateLabel': dateLabel,
      'place': place.toJsonForProtocol(),
      'asset': asset.toJsonForProtocol(),
      'teaser': teaser,
      'sourceAttribution': sourceAttribution,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DailyTimeCapsuleDtoImpl extends DailyTimeCapsuleDto {
  _DailyTimeCapsuleDtoImpl({
    required String dateLabel,
    required _i1bb1x6v.Place place,
    required _ik2yt89d.HistoricalAsset asset,
    required String teaser,
    required String sourceAttribution,
  }) : super._(
         dateLabel: dateLabel,
         place: place,
         asset: asset,
         teaser: teaser,
         sourceAttribution: sourceAttribution,
       );

  /// Returns a shallow copy of this [DailyTimeCapsuleDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DailyTimeCapsuleDto copyWith({
    String? dateLabel,
    _i1bb1x6v.Place? place,
    _ik2yt89d.HistoricalAsset? asset,
    String? teaser,
    String? sourceAttribution,
  }) {
    return DailyTimeCapsuleDto(
      dateLabel: dateLabel ?? this.dateLabel,
      place: place ?? this.place.copyWith(),
      asset: asset ?? this.asset.copyWith(),
      teaser: teaser ?? this.teaser,
      sourceAttribution: sourceAttribution ?? this.sourceAttribution,
    );
  }
}
