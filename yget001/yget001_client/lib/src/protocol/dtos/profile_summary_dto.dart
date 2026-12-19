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
import '../enums/app_role.dart' as _icwue5t9;

abstract class ProfileSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileSummaryDto._({
    required this.authUserId,
    required this.role,
    this.department,
    required this.savedCount,
    required this.collectionCount,
    required this.memoriesSubmitted,
    required this.pinsSubmitted,
    required this.damageReportsSubmitted,
    required this.journeysStarted,
  });

  factory ProfileSummaryDto({
    required String authUserId,
    required _icwue5t9.AppRole role,
    String? department,
    required int savedCount,
    required int collectionCount,
    required int memoriesSubmitted,
    required int pinsSubmitted,
    required int damageReportsSubmitted,
    required int journeysStarted,
  }) = _ProfileSummaryDtoImpl;

  factory ProfileSummaryDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileSummaryDto(
      authUserId: jsonSerialization['authUserId'] as String,
      role: _icwue5t9.AppRole.fromJson((jsonSerialization['role'] as String)),
      department: jsonSerialization['department'] as String?,
      savedCount: jsonSerialization['savedCount'] as int,
      collectionCount: jsonSerialization['collectionCount'] as int,
      memoriesSubmitted: jsonSerialization['memoriesSubmitted'] as int,
      pinsSubmitted: jsonSerialization['pinsSubmitted'] as int,
      damageReportsSubmitted:
          jsonSerialization['damageReportsSubmitted'] as int,
      journeysStarted: jsonSerialization['journeysStarted'] as int,
    );
  }

  String authUserId;

  _icwue5t9.AppRole role;

  String? department;

  int savedCount;

  int collectionCount;

  int memoriesSubmitted;

  int pinsSubmitted;

  int damageReportsSubmitted;

  int journeysStarted;

  /// Returns a shallow copy of this [ProfileSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileSummaryDto copyWith({
    String? authUserId,
    _icwue5t9.AppRole? role,
    String? department,
    int? savedCount,
    int? collectionCount,
    int? memoriesSubmitted,
    int? pinsSubmitted,
    int? damageReportsSubmitted,
    int? journeysStarted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileSummaryDto',
      'authUserId': authUserId,
      'role': role.toJson(),
      if (department != null) 'department': department,
      'savedCount': savedCount,
      'collectionCount': collectionCount,
      'memoriesSubmitted': memoriesSubmitted,
      'pinsSubmitted': pinsSubmitted,
      'damageReportsSubmitted': damageReportsSubmitted,
      'journeysStarted': journeysStarted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileSummaryDto',
      'authUserId': authUserId,
      'role': role.toJson(),
      if (department != null) 'department': department,
      'savedCount': savedCount,
      'collectionCount': collectionCount,
      'memoriesSubmitted': memoriesSubmitted,
      'pinsSubmitted': pinsSubmitted,
      'damageReportsSubmitted': damageReportsSubmitted,
      'journeysStarted': journeysStarted,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfileSummaryDtoImpl extends ProfileSummaryDto {
  _ProfileSummaryDtoImpl({
    required String authUserId,
    required _icwue5t9.AppRole role,
    String? department,
    required int savedCount,
    required int collectionCount,
    required int memoriesSubmitted,
    required int pinsSubmitted,
    required int damageReportsSubmitted,
    required int journeysStarted,
  }) : super._(
         authUserId: authUserId,
         role: role,
         department: department,
         savedCount: savedCount,
         collectionCount: collectionCount,
         memoriesSubmitted: memoriesSubmitted,
         pinsSubmitted: pinsSubmitted,
         damageReportsSubmitted: damageReportsSubmitted,
         journeysStarted: journeysStarted,
       );

  /// Returns a shallow copy of this [ProfileSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileSummaryDto copyWith({
    String? authUserId,
    _icwue5t9.AppRole? role,
    Object? department = _Undefined,
    int? savedCount,
    int? collectionCount,
    int? memoriesSubmitted,
    int? pinsSubmitted,
    int? damageReportsSubmitted,
    int? journeysStarted,
  }) {
    return ProfileSummaryDto(
      authUserId: authUserId ?? this.authUserId,
      role: role ?? this.role,
      department: department is String? ? department : this.department,
      savedCount: savedCount ?? this.savedCount,
      collectionCount: collectionCount ?? this.collectionCount,
      memoriesSubmitted: memoriesSubmitted ?? this.memoriesSubmitted,
      pinsSubmitted: pinsSubmitted ?? this.pinsSubmitted,
      damageReportsSubmitted:
          damageReportsSubmitted ?? this.damageReportsSubmitted,
      journeysStarted: journeysStarted ?? this.journeysStarted,
    );
  }
}
