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

abstract class VideoItem
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  VideoItem._({
    required this.name,
    required this.type,
    required this.url,
  });

  factory VideoItem({
    required String name,
    required int type,
    required String url,
  }) = _VideoItemImpl;

  factory VideoItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return VideoItem(
      name: jsonSerialization['name'] as String,
      type: jsonSerialization['type'] as int,
      url: jsonSerialization['url'] as String,
    );
  }

  String name;

  int type;

  String url;

  /// Returns a shallow copy of this [VideoItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  VideoItem copyWith({
    String? name,
    int? type,
    String? url,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VideoItem',
      'name': name,
      'type': type,
      'url': url,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VideoItem',
      'name': name,
      'type': type,
      'url': url,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _VideoItemImpl extends VideoItem {
  _VideoItemImpl({
    required String name,
    required int type,
    required String url,
  }) : super._(
         name: name,
         type: type,
         url: url,
       );

  /// Returns a shallow copy of this [VideoItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  VideoItem copyWith({
    String? name,
    int? type,
    String? url,
  }) {
    return VideoItem(
      name: name ?? this.name,
      type: type ?? this.type,
      url: url ?? this.url,
    );
  }
}
