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

abstract class EmergencyNumberDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EmergencyNumberDto._({
    required this.label,
    required this.number,
    required this.description,
    required this.verifiedNote,
  });

  factory EmergencyNumberDto({
    required String label,
    required String number,
    required String description,
    required String verifiedNote,
  }) = _EmergencyNumberDtoImpl;

  factory EmergencyNumberDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return EmergencyNumberDto(
      label: jsonSerialization['label'] as String,
      number: jsonSerialization['number'] as String,
      description: jsonSerialization['description'] as String,
      verifiedNote: jsonSerialization['verifiedNote'] as String,
    );
  }

  String label;

  String number;

  String description;

  String verifiedNote;

  /// Returns a shallow copy of this [EmergencyNumberDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EmergencyNumberDto copyWith({
    String? label,
    String? number,
    String? description,
    String? verifiedNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EmergencyNumberDto',
      'label': label,
      'number': number,
      'description': description,
      'verifiedNote': verifiedNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EmergencyNumberDto',
      'label': label,
      'number': number,
      'description': description,
      'verifiedNote': verifiedNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EmergencyNumberDtoImpl extends EmergencyNumberDto {
  _EmergencyNumberDtoImpl({
    required String label,
    required String number,
    required String description,
    required String verifiedNote,
  }) : super._(
         label: label,
         number: number,
         description: description,
         verifiedNote: verifiedNote,
       );

  /// Returns a shallow copy of this [EmergencyNumberDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EmergencyNumberDto copyWith({
    String? label,
    String? number,
    String? description,
    String? verifiedNote,
  }) {
    return EmergencyNumberDto(
      label: label ?? this.label,
      number: number ?? this.number,
      description: description ?? this.description,
      verifiedNote: verifiedNote ?? this.verifiedNote,
    );
  }
}
