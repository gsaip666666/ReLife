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

abstract class ComponentSpec
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ComponentSpec._({
    this.id,
    required this.listingId,
    required this.specKey,
    required this.specLabel,
    required this.specValue,
    this.numericValue,
    this.unit,
  });

  factory ComponentSpec({
    int? id,
    required int listingId,
    required String specKey,
    required String specLabel,
    required String specValue,
    double? numericValue,
    String? unit,
  }) = _ComponentSpecImpl;

  factory ComponentSpec.fromJson(Map<String, dynamic> jsonSerialization) {
    return ComponentSpec(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      specKey: jsonSerialization['specKey'] as String,
      specLabel: jsonSerialization['specLabel'] as String,
      specValue: jsonSerialization['specValue'] as String,
      numericValue: (jsonSerialization['numericValue'] as num?)?.toDouble(),
      unit: jsonSerialization['unit'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int listingId;

  String specKey;

  String specLabel;

  String specValue;

  double? numericValue;

  String? unit;

  /// Returns a shallow copy of this [ComponentSpec]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ComponentSpec copyWith({
    int? id,
    int? listingId,
    String? specKey,
    String? specLabel,
    String? specValue,
    double? numericValue,
    String? unit,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComponentSpec',
      if (id != null) 'id': id,
      'listingId': listingId,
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
      '__className__': 'ComponentSpec',
      if (id != null) 'id': id,
      'listingId': listingId,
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

class _ComponentSpecImpl extends ComponentSpec {
  _ComponentSpecImpl({
    int? id,
    required int listingId,
    required String specKey,
    required String specLabel,
    required String specValue,
    double? numericValue,
    String? unit,
  }) : super._(
         id: id,
         listingId: listingId,
         specKey: specKey,
         specLabel: specLabel,
         specValue: specValue,
         numericValue: numericValue,
         unit: unit,
       );

  /// Returns a shallow copy of this [ComponentSpec]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ComponentSpec copyWith({
    Object? id = _Undefined,
    int? listingId,
    String? specKey,
    String? specLabel,
    String? specValue,
    Object? numericValue = _Undefined,
    Object? unit = _Undefined,
  }) {
    return ComponentSpec(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      specKey: specKey ?? this.specKey,
      specLabel: specLabel ?? this.specLabel,
      specValue: specValue ?? this.specValue,
      numericValue: numericValue is double? ? numericValue : this.numericValue,
      unit: unit is String? ? unit : this.unit,
    );
  }
}
