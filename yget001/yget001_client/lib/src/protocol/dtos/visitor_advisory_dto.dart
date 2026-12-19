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

abstract class VisitorAdvisoryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VisitorAdvisoryDto._({
    required this.title,
    required this.detail,
    required this.sourceLabel,
    this.sourceUrl,
  });

  factory VisitorAdvisoryDto({
    required String title,
    required String detail,
    required String sourceLabel,
    String? sourceUrl,
  }) = _VisitorAdvisoryDtoImpl;

  factory VisitorAdvisoryDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return VisitorAdvisoryDto(
      title: jsonSerialization['title'] as String,
      detail: jsonSerialization['detail'] as String,
      sourceLabel: jsonSerialization['sourceLabel'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String?,
    );
  }

  String title;

  String detail;

  String sourceLabel;

  String? sourceUrl;

  /// Returns a shallow copy of this [VisitorAdvisoryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VisitorAdvisoryDto copyWith({
    String? title,
    String? detail,
    String? sourceLabel,
    String? sourceUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VisitorAdvisoryDto',
      'title': title,
      'detail': detail,
      'sourceLabel': sourceLabel,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VisitorAdvisoryDto',
      'title': title,
      'detail': detail,
      'sourceLabel': sourceLabel,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VisitorAdvisoryDtoImpl extends VisitorAdvisoryDto {
  _VisitorAdvisoryDtoImpl({
    required String title,
    required String detail,
    required String sourceLabel,
    String? sourceUrl,
  }) : super._(
         title: title,
         detail: detail,
         sourceLabel: sourceLabel,
         sourceUrl: sourceUrl,
       );

  /// Returns a shallow copy of this [VisitorAdvisoryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VisitorAdvisoryDto copyWith({
    String? title,
    String? detail,
    String? sourceLabel,
    Object? sourceUrl = _Undefined,
  }) {
    return VisitorAdvisoryDto(
      title: title ?? this.title,
      detail: detail ?? this.detail,
      sourceLabel: sourceLabel ?? this.sourceLabel,
      sourceUrl: sourceUrl is String? ? sourceUrl : this.sourceUrl,
    );
  }
}
