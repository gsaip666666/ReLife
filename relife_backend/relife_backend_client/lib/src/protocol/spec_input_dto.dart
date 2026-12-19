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

abstract class SpecInputDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SpecInputDto._({
    required this.specKey,
    required this.specLabel,
    required this.specValue,
    this.numericValue,
    this.unit,
  });

  factory SpecInputDto({
    required String specKey,
    required String specLabel,
    required String specValue,
    double? numericValue,
    String? unit,
  }) = _SpecInputDtoImpl;

  factory SpecInputDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return SpecInputDto(
      specKey: jsonSerialization['specKey'] as String,
      specLabel: jsonSerialization['specLabel'] as String,
      specValue: jsonSerialization['specValue'] as String,
      numericValue: (jsonSerialization['numericValue'] as num?)?.toDouble(),
      unit: jsonSerialization['unit'] as String?,
    );
  }

  String specKey;

  String specLabel;

  String specValue;

  double? numericValue;

  String? unit;

  /// Returns a shallow copy of this [SpecInputDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SpecInputDto copyWith({
    String? specKey,
    String? specLabel,
    String? specValue,
    double? numericValue,
    String? unit,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SpecInputDto',
      'specKey': specKey,
      'specLabel': specLabel,
      'specValue': specValue,
      if (numericValue != null) 'numericValue': numericValue,
      if (unit != null) 'unit': unit,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SpecInputDto',
      'specKey': specKey,
      'specLabel': specLabel,
      'specValue': specValue,
      if (numericValue != null) 'numericValue': numericValue,
      if (unit != null) 'unit': unit,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SpecInputDtoImpl extends SpecInputDto {
  _SpecInputDtoImpl({
    required String specKey,
    required String specLabel,
    required String specValue,
    double? numericValue,
    String? unit,
  }) : super._(
         specKey: specKey,
         specLabel: specLabel,
         specValue: specValue,
         numericValue: numericValue,
         unit: unit,
       );

  /// Returns a shallow copy of this [SpecInputDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SpecInputDto copyWith({
    String? specKey,
    String? specLabel,
    String? specValue,
    Object? numericValue = _Undefined,
    Object? unit = _Undefined,
  }) {
    return SpecInputDto(
      specKey: specKey ?? this.specKey,
      specLabel: specLabel ?? this.specLabel,
      specValue: specValue ?? this.specValue,
      numericValue: numericValue is double? ? numericValue : this.numericValue,
      unit: unit is String? ? unit : this.unit,
    );
  }
}
