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

abstract class PlayItem
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  PlayItem._({
    required this.playTitle,
    required this.cTitleOutput,
    required this.playUrl,
  });

  factory PlayItem({
    required String playTitle,
    required String cTitleOutput,
    required String playUrl,
  }) = _PlayItemImpl;

  factory PlayItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayItem(
      playTitle: jsonSerialization['playTitle'] as String,
      cTitleOutput: jsonSerialization['cTitleOutput'] as String,
      playUrl: jsonSerialization['playUrl'] as String,
    );
  }

  String playTitle;

  String cTitleOutput;

  String playUrl;

  /// Returns a shallow copy of this [PlayItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PlayItem copyWith({
    String? playTitle,
    String? cTitleOutput,
    String? playUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayItem',
      'playTitle': playTitle,
      'cTitleOutput': cTitleOutput,
      'playUrl': playUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlayItem',
      'playTitle': playTitle,
      'cTitleOutput': cTitleOutput,
      'playUrl': playUrl,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _PlayItemImpl extends PlayItem {
  _PlayItemImpl({
    required String playTitle,
    required String cTitleOutput,
    required String playUrl,
  }) : super._(
         playTitle: playTitle,
         cTitleOutput: cTitleOutput,
         playUrl: playUrl,
       );

  /// Returns a shallow copy of this [PlayItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PlayItem copyWith({
    String? playTitle,
    String? cTitleOutput,
    String? playUrl,
  }) {
    return PlayItem(
      playTitle: playTitle ?? this.playTitle,
      cTitleOutput: cTitleOutput ?? this.cTitleOutput,
      playUrl: playUrl ?? this.playUrl,
    );
  }
}
