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

abstract class ElectronicsCategory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ElectronicsCategory._({
    this.id,
    required this.key,
    required this.label,
    required this.shortLabel,
    required this.description,
    required this.displayOrder,
  });

  factory ElectronicsCategory({
    int? id,
    required String key,
    required String label,
    required String shortLabel,
    required String description,
    required int displayOrder,
  }) = _ElectronicsCategoryImpl;

  factory ElectronicsCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return ElectronicsCategory(
      id: jsonSerialization['id'] as int?,
      key: jsonSerialization['key'] as String,
      label: jsonSerialization['label'] as String,
      shortLabel: jsonSerialization['shortLabel'] as String,
      description: jsonSerialization['description'] as String,
      displayOrder: jsonSerialization['displayOrder'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String key;

  String label;

  String shortLabel;

  String description;

  int displayOrder;

  /// Returns a shallow copy of this [ElectronicsCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ElectronicsCategory copyWith({
    int? id,
    String? key,
    String? label,
    String? shortLabel,
    String? description,
    int? displayOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ElectronicsCategory',
      if (id != null) 'id': id,
      'key': key,
      'label': label,
      'shortLabel': shortLabel,
      'description': description,
      'displayOrder': displayOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ElectronicsCategory',
      if (id != null) 'id': id,
      'key': key,
      'label': label,
      'shortLabel': shortLabel,
      'description': description,
      'displayOrder': displayOrder,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ElectronicsCategoryImpl extends ElectronicsCategory {
  _ElectronicsCategoryImpl({
    int? id,
    required String key,
    required String label,
    required String shortLabel,
    required String description,
    required int displayOrder,
  }) : super._(
         id: id,
         key: key,
         label: label,
         shortLabel: shortLabel,
         description: description,
         displayOrder: displayOrder,
       );

  /// Returns a shallow copy of this [ElectronicsCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ElectronicsCategory copyWith({
    Object? id = _Undefined,
    String? key,
    String? label,
    String? shortLabel,
    String? description,
    int? displayOrder,
  }) {
    return ElectronicsCategory(
      id: id is int? ? id : this.id,
      key: key ?? this.key,
      label: label ?? this.label,
      shortLabel: shortLabel ?? this.shortLabel,
      description: description ?? this.description,
      displayOrder: displayOrder ?? this.displayOrder,
    );
  }
}
