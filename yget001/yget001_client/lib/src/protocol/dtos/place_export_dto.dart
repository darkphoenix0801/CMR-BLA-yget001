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
import '../tables/condition_record.dart' as _ign0ryzo;
import '../tables/damage_report.dart' as _iio7jmlg;
import '../tables/historical_asset.dart' as _ik2yt89d;
import '../tables/place.dart' as _i1bb1x6v;
import '../tables/prevention_measure.dart' as _iykcqjea;

abstract class PlaceExportDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlaceExportDto._({
    required this.generatedAt,
    required this.place,
    this.conditionRecord,
    required this.preventionMeasures,
    required this.reports,
    required this.assets,
    required this.disclaimer,
  });

  factory PlaceExportDto({
    required DateTime generatedAt,
    required _i1bb1x6v.Place place,
    _ign0ryzo.ConditionRecord? conditionRecord,
    required List<_iykcqjea.PreventionMeasure> preventionMeasures,
    required List<_iio7jmlg.DamageReport> reports,
    required List<_ik2yt89d.HistoricalAsset> assets,
    required String disclaimer,
  }) = _PlaceExportDtoImpl;

  factory PlaceExportDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaceExportDto(
      generatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['generatedAt'],
      ),
      place: _iio4b46s.Protocol().deserialize<_i1bb1x6v.Place>(
        jsonSerialization['place'],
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
      reports: _iio4b46s.Protocol().deserialize<List<_iio7jmlg.DamageReport>>(
        jsonSerialization['reports'],
      ),
      assets: _iio4b46s.Protocol().deserialize<List<_ik2yt89d.HistoricalAsset>>(
        jsonSerialization['assets'],
      ),
      disclaimer: jsonSerialization['disclaimer'] as String,
    );
  }

  DateTime generatedAt;

  _i1bb1x6v.Place place;

  _ign0ryzo.ConditionRecord? conditionRecord;

  List<_iykcqjea.PreventionMeasure> preventionMeasures;

  List<_iio7jmlg.DamageReport> reports;

  List<_ik2yt89d.HistoricalAsset> assets;

  String disclaimer;

  /// Returns a shallow copy of this [PlaceExportDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlaceExportDto copyWith({
    DateTime? generatedAt,
    _i1bb1x6v.Place? place,
    _ign0ryzo.ConditionRecord? conditionRecord =
        const _UndefinedPlaceExportDto$conditionRecord(),
    List<_iykcqjea.PreventionMeasure>? preventionMeasures,
    List<_iio7jmlg.DamageReport>? reports,
    List<_ik2yt89d.HistoricalAsset>? assets,
    String? disclaimer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaceExportDto',
      'generatedAt': generatedAt.toJson(),
      'place': place.toJson(),
      if (conditionRecord != null) 'conditionRecord': conditionRecord?.toJson(),
      'preventionMeasures': preventionMeasures.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'reports': reports.toJson(valueToJson: (v) => v.toJson()),
      'assets': assets.toJson(valueToJson: (v) => v.toJson()),
      'disclaimer': disclaimer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaceExportDto',
      'generatedAt': generatedAt.toJson(),
      'place': place.toJsonForProtocol(),
      if (conditionRecord != null)
        'conditionRecord': conditionRecord?.toJsonForProtocol(),
      'preventionMeasures': preventionMeasures.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'reports': reports.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'assets': assets.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'disclaimer': disclaimer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedPlaceExportDto$conditionRecord extends _isc.UndefinedSentinel
    implements _ign0ryzo.ConditionRecord {
  const _UndefinedPlaceExportDto$conditionRecord();
}

class _PlaceExportDtoImpl extends PlaceExportDto {
  _PlaceExportDtoImpl({
    required DateTime generatedAt,
    required _i1bb1x6v.Place place,
    _ign0ryzo.ConditionRecord? conditionRecord,
    required List<_iykcqjea.PreventionMeasure> preventionMeasures,
    required List<_iio7jmlg.DamageReport> reports,
    required List<_ik2yt89d.HistoricalAsset> assets,
    required String disclaimer,
  }) : super._(
         generatedAt: generatedAt,
         place: place,
         conditionRecord: conditionRecord,
         preventionMeasures: preventionMeasures,
         reports: reports,
         assets: assets,
         disclaimer: disclaimer,
       );

  /// Returns a shallow copy of this [PlaceExportDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlaceExportDto copyWith({
    DateTime? generatedAt,
    _i1bb1x6v.Place? place,
    _ign0ryzo.ConditionRecord? conditionRecord =
        const _UndefinedPlaceExportDto$conditionRecord(),
    List<_iykcqjea.PreventionMeasure>? preventionMeasures,
    List<_iio7jmlg.DamageReport>? reports,
    List<_ik2yt89d.HistoricalAsset>? assets,
    String? disclaimer,
  }) {
    return PlaceExportDto(
      generatedAt: generatedAt ?? this.generatedAt,
      place: place ?? this.place.copyWith(),
      conditionRecord: conditionRecord is _isc.UndefinedSentinel
          ? this.conditionRecord?.copyWith()
          : conditionRecord,
      preventionMeasures:
          preventionMeasures ??
          this.preventionMeasures.map((e0) => e0.copyWith()).toList(),
      reports: reports ?? this.reports.map((e0) => e0.copyWith()).toList(),
      assets: assets ?? this.assets.map((e0) => e0.copyWith()).toList(),
      disclaimer: disclaimer ?? this.disclaimer,
    );
  }
}
