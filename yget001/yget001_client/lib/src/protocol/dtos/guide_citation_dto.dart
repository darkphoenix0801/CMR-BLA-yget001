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
import '../enums/verification_label.dart' as _isjawvgs;

abstract class GuideCitationDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuideCitationDto._({
    required this.recordType,
    required this.recordId,
    required this.title,
    this.yearLabel,
    required this.sourceName,
    required this.sourceUrl,
    required this.verificationLabel,
  });

  factory GuideCitationDto({
    required String recordType,
    required int recordId,
    required String title,
    String? yearLabel,
    required String sourceName,
    required String sourceUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
  }) = _GuideCitationDtoImpl;

  factory GuideCitationDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuideCitationDto(
      recordType: jsonSerialization['recordType'] as String,
      recordId: jsonSerialization['recordId'] as int,
      title: jsonSerialization['title'] as String,
      yearLabel: jsonSerialization['yearLabel'] as String?,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      verificationLabel: _isjawvgs.VerificationLabel.fromJson(
        (jsonSerialization['verificationLabel'] as String),
      ),
    );
  }

  String recordType;

  int recordId;

  String title;

  String? yearLabel;

  String sourceName;

  String sourceUrl;

  _isjawvgs.VerificationLabel verificationLabel;

  /// Returns a shallow copy of this [GuideCitationDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuideCitationDto copyWith({
    String? recordType,
    int? recordId,
    String? title,
    String? yearLabel,
    String? sourceName,
    String? sourceUrl,
    _isjawvgs.VerificationLabel? verificationLabel,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuideCitationDto',
      'recordType': recordType,
      'recordId': recordId,
      'title': title,
      if (yearLabel != null) 'yearLabel': yearLabel,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'verificationLabel': verificationLabel.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuideCitationDto',
      'recordType': recordType,
      'recordId': recordId,
      'title': title,
      if (yearLabel != null) 'yearLabel': yearLabel,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'verificationLabel': verificationLabel.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuideCitationDtoImpl extends GuideCitationDto {
  _GuideCitationDtoImpl({
    required String recordType,
    required int recordId,
    required String title,
    String? yearLabel,
    required String sourceName,
    required String sourceUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
  }) : super._(
         recordType: recordType,
         recordId: recordId,
         title: title,
         yearLabel: yearLabel,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         verificationLabel: verificationLabel,
       );

  /// Returns a shallow copy of this [GuideCitationDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuideCitationDto copyWith({
    String? recordType,
    int? recordId,
    String? title,
    Object? yearLabel = _Undefined,
    String? sourceName,
    String? sourceUrl,
    _isjawvgs.VerificationLabel? verificationLabel,
  }) {
    return GuideCitationDto(
      recordType: recordType ?? this.recordType,
      recordId: recordId ?? this.recordId,
      title: title ?? this.title,
      yearLabel: yearLabel is String? ? yearLabel : this.yearLabel,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      verificationLabel: verificationLabel ?? this.verificationLabel,
    );
  }
}
