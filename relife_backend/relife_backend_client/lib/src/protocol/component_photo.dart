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

abstract class ComponentPhoto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ComponentPhoto._({
    this.id,
    required this.listingId,
    required this.storagePath,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.displayOrder,
    required this.createdAt,
  });

  factory ComponentPhoto({
    int? id,
    required int listingId,
    required String storagePath,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required int displayOrder,
    required DateTime createdAt,
  }) = _ComponentPhotoImpl;

  factory ComponentPhoto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ComponentPhoto(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      storagePath: jsonSerialization['storagePath'] as String,
      fileName: jsonSerialization['fileName'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      displayOrder: jsonSerialization['displayOrder'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int listingId;

  String storagePath;

  String fileName;

  String mimeType;

  int sizeBytes;

  int displayOrder;

  DateTime createdAt;

  /// Returns a shallow copy of this [ComponentPhoto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ComponentPhoto copyWith({
    int? id,
    int? listingId,
    String? storagePath,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    int? displayOrder,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComponentPhoto',
      if (id != null) 'id': id,
      'listingId': listingId,
      'storagePath': storagePath,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'displayOrder': displayOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ComponentPhoto',
      if (id != null) 'id': id,
      'listingId': listingId,
      'storagePath': storagePath,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'displayOrder': displayOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ComponentPhotoImpl extends ComponentPhoto {
  _ComponentPhotoImpl({
    int? id,
    required int listingId,
    required String storagePath,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required int displayOrder,
    required DateTime createdAt,
  }) : super._(
         id: id,
         listingId: listingId,
         storagePath: storagePath,
         fileName: fileName,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         displayOrder: displayOrder,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ComponentPhoto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ComponentPhoto copyWith({
    Object? id = _Undefined,
    int? listingId,
    String? storagePath,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    int? displayOrder,
    DateTime? createdAt,
  }) {
    return ComponentPhoto(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      storagePath: storagePath ?? this.storagePath,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      displayOrder: displayOrder ?? this.displayOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
