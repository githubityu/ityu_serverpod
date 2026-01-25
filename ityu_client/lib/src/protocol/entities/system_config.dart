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
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class SystemConfig implements _i1.SerializableModel {
  SystemConfig._({
    this.id,
    required this.configKey,
    required this.configValue,
    this.description,
  });

  factory SystemConfig({
    int? id,
    required String configKey,
    required String configValue,
    String? description,
  }) = _SystemConfigImpl;

  factory SystemConfig.fromJson(Map<String, dynamic> jsonSerialization) {
    return SystemConfig(
      id: jsonSerialization['id'] as int?,
      configKey: jsonSerialization['configKey'] as String,
      configValue: jsonSerialization['configValue'] as String,
      description: jsonSerialization['description'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String configKey;

  String configValue;

  String? description;

  /// Returns a shallow copy of this [SystemConfig]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SystemConfig copyWith({
    int? id,
    String? configKey,
    String? configValue,
    String? description,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SystemConfig',
      if (id != null) 'id': id,
      'configKey': configKey,
      'configValue': configValue,
      if (description != null) 'description': description,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SystemConfigImpl extends SystemConfig {
  _SystemConfigImpl({
    int? id,
    required String configKey,
    required String configValue,
    String? description,
  }) : super._(
         id: id,
         configKey: configKey,
         configValue: configValue,
         description: description,
       );

  /// Returns a shallow copy of this [SystemConfig]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SystemConfig copyWith({
    Object? id = _Undefined,
    String? configKey,
    String? configValue,
    Object? description = _Undefined,
  }) {
    return SystemConfig(
      id: id is int? ? id : this.id,
      configKey: configKey ?? this.configKey,
      configValue: configValue ?? this.configValue,
      description: description is String? ? description : this.description,
    );
  }
}
