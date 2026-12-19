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

enum PreventionStatus implements _isc.SerializableModel {
  planned,
  inProgress,
  completed,
  postponed;

  static PreventionStatus fromJson(String name) {
    switch (name) {
      case 'planned':
        return PreventionStatus.planned;
      case 'inProgress':
        return PreventionStatus.inProgress;
      case 'completed':
        return PreventionStatus.completed;
      case 'postponed':
        return PreventionStatus.postponed;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "PreventionStatus"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
