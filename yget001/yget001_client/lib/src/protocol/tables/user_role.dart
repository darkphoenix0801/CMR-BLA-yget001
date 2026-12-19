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

abstract class UserRole
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserRole._({
    this.id,
    required this.authUserId,
    _icwue5t9.AppRole? role,
    this.department,
    required this.assignedBy,
    DateTime? assignedAt,
  }) : role = role ?? _icwue5t9.AppRole.citizen,
       assignedAt = assignedAt ?? DateTime.now();

  factory UserRole({
    int? id,
    required String authUserId,
    _icwue5t9.AppRole? role,
    String? department,
    required String assignedBy,
    DateTime? assignedAt,
  }) = _UserRoleImpl;

  factory UserRole.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserRole(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      role: jsonSerialization['role'] == null
          ? null
          : _icwue5t9.AppRole.fromJson((jsonSerialization['role'] as String)),
      department: jsonSerialization['department'] as String?,
      assignedBy: jsonSerialization['assignedBy'] as String,
      assignedAt: jsonSerialization['assignedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['assignedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String authUserId;

  _icwue5t9.AppRole role;

  String? department;

  String assignedBy;

  DateTime assignedAt;

  /// Returns a shallow copy of this [UserRole]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserRole copyWith({
    int? id,
    String? authUserId,
    _icwue5t9.AppRole? role,
    String? department,
    String? assignedBy,
    DateTime? assignedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserRole',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'role': role.toJson(),
      if (department != null) 'department': department,
      'assignedBy': assignedBy,
      'assignedAt': assignedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserRole',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'role': role.toJson(),
      if (department != null) 'department': department,
      'assignedBy': assignedBy,
      'assignedAt': assignedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserRoleImpl extends UserRole {
  _UserRoleImpl({
    int? id,
    required String authUserId,
    _icwue5t9.AppRole? role,
    String? department,
    required String assignedBy,
    DateTime? assignedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         role: role,
         department: department,
         assignedBy: assignedBy,
         assignedAt: assignedAt,
       );

  /// Returns a shallow copy of this [UserRole]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserRole copyWith({
    Object? id = _Undefined,
    String? authUserId,
    _icwue5t9.AppRole? role,
    Object? department = _Undefined,
    String? assignedBy,
    DateTime? assignedAt,
  }) {
    return UserRole(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      role: role ?? this.role,
      department: department is String? ? department : this.department,
      assignedBy: assignedBy ?? this.assignedBy,
      assignedAt: assignedAt ?? this.assignedAt,
    );
  }
}
