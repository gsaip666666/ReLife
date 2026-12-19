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
import 'package:relife_backend_server/src/generated/protocol.dart' as _ix09anr2;
import 'package:serverpod/serverpod.dart' as _is;

abstract class ScanSuggestionDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ScanSuggestionDto._({
    required this.suggestedTitle,
    required this.suggestedCategoryKey,
    required this.suggestedSpecs,
    required this.confidenceNote,
  });

  factory ScanSuggestionDto({
    required String suggestedTitle,
    required String suggestedCategoryKey,
    required Map<String, String> suggestedSpecs,
    required String confidenceNote,
  }) = _ScanSuggestionDtoImpl;

  factory ScanSuggestionDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScanSuggestionDto(
      suggestedTitle: jsonSerialization['suggestedTitle'] as String,
      suggestedCategoryKey: jsonSerialization['suggestedCategoryKey'] as String,
      suggestedSpecs: _ix09anr2.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['suggestedSpecs'],
      ),
      confidenceNote: jsonSerialization['confidenceNote'] as String,
    );
  }

  String suggestedTitle;

  String suggestedCategoryKey;

  Map<String, String> suggestedSpecs;

  String confidenceNote;

  /// Returns a shallow copy of this [ScanSuggestionDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ScanSuggestionDto copyWith({
    String? suggestedTitle,
    String? suggestedCategoryKey,
    Map<String, String>? suggestedSpecs,
    String? confidenceNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScanSuggestionDto',
      'suggestedTitle': suggestedTitle,
      'suggestedCategoryKey': suggestedCategoryKey,
      'suggestedSpecs': suggestedSpecs.toJson(),
      'confidenceNote': confidenceNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScanSuggestionDto',
      'suggestedTitle': suggestedTitle,
      'suggestedCategoryKey': suggestedCategoryKey,
      'suggestedSpecs': suggestedSpecs.toJson(),
      'confidenceNote': confidenceNote,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _ScanSuggestionDtoImpl extends ScanSuggestionDto {
  _ScanSuggestionDtoImpl({
    required String suggestedTitle,
    required String suggestedCategoryKey,
    required Map<String, String> suggestedSpecs,
    required String confidenceNote,
  }) : super._(
         suggestedTitle: suggestedTitle,
         suggestedCategoryKey: suggestedCategoryKey,
         suggestedSpecs: suggestedSpecs,
         confidenceNote: confidenceNote,
       );

  /// Returns a shallow copy of this [ScanSuggestionDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ScanSuggestionDto copyWith({
    String? suggestedTitle,
    String? suggestedCategoryKey,
    Map<String, String>? suggestedSpecs,
    String? confidenceNote,
  }) {
    return ScanSuggestionDto(
      suggestedTitle: suggestedTitle ?? this.suggestedTitle,
      suggestedCategoryKey: suggestedCategoryKey ?? this.suggestedCategoryKey,
      suggestedSpecs:
          suggestedSpecs ??
          this.suggestedSpecs.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      confidenceNote: confidenceNote ?? this.confidenceNote,
    );
  }
}
