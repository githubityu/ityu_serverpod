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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class SimpleData
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SimpleData._({required this.data});

  factory SimpleData({required String data}) = _SimpleDataImpl;

  factory SimpleData.fromJson(Map<String, dynamic> jsonSerialization) {
    return SimpleData(data: jsonSerialization['data'] as String);
  }

  String data;

  /// Returns a shallow copy of this [SimpleData]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SimpleData copyWith({String? data});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SimpleData',
      'data': data,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SimpleData',
      'data': data,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SimpleDataImpl extends SimpleData {
  _SimpleDataImpl({required String data}) : super._(data: data);

  /// Returns a shallow copy of this [SimpleData]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SimpleData copyWith({String? data}) {
    return SimpleData(data: data ?? this.data);
  }
}
