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

abstract class AppHealthStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppHealthStatus._({
    required this.status,
    required this.service,
    required this.timestamp,
    required this.placeCount,
    required this.aiConfigured,
  });

  factory AppHealthStatus({
    required String status,
    required String service,
    required DateTime timestamp,
    required int placeCount,
    required bool aiConfigured,
  }) = _AppHealthStatusImpl;

  factory AppHealthStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppHealthStatus(
      status: jsonSerialization['status'] as String,
      service: jsonSerialization['service'] as String,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      placeCount: jsonSerialization['placeCount'] as int,
      aiConfigured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['aiConfigured'],
      ),
    );
  }

  String status;

  String service;

  DateTime timestamp;

  int placeCount;

  bool aiConfigured;

  /// Returns a shallow copy of this [AppHealthStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppHealthStatus copyWith({
    String? status,
    String? service,
    DateTime? timestamp,
    int? placeCount,
    bool? aiConfigured,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppHealthStatus',
      'status': status,
      'service': service,
      'timestamp': timestamp.toJson(),
      'placeCount': placeCount,
      'aiConfigured': aiConfigured,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppHealthStatus',
      'status': status,
      'service': service,
      'timestamp': timestamp.toJson(),
      'placeCount': placeCount,
      'aiConfigured': aiConfigured,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AppHealthStatusImpl extends AppHealthStatus {
  _AppHealthStatusImpl({
    required String status,
    required String service,
    required DateTime timestamp,
    required int placeCount,
    required bool aiConfigured,
  }) : super._(
         status: status,
         service: service,
         timestamp: timestamp,
         placeCount: placeCount,
         aiConfigured: aiConfigured,
       );

  /// Returns a shallow copy of this [AppHealthStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppHealthStatus copyWith({
    String? status,
    String? service,
    DateTime? timestamp,
    int? placeCount,
    bool? aiConfigured,
  }) {
    return AppHealthStatus(
      status: status ?? this.status,
      service: service ?? this.service,
      timestamp: timestamp ?? this.timestamp,
      placeCount: placeCount ?? this.placeCount,
      aiConfigured: aiConfigured ?? this.aiConfigured,
    );
  }
}
