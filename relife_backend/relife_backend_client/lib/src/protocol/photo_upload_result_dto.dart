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

abstract class PhotoUploadResultDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PhotoUploadResultDto._({
    required this.storagePath,
    required this.fileName,
    required this.sizeBytes,
  });

  factory PhotoUploadResultDto({
    required String storagePath,
    required String fileName,
    required int sizeBytes,
  }) = _PhotoUploadResultDtoImpl;

  factory PhotoUploadResultDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PhotoUploadResultDto(
      storagePath: jsonSerialization['storagePath'] as String,
      fileName: jsonSerialization['fileName'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
    );
  }

  String storagePath;

  String fileName;

  int sizeBytes;

  /// Returns a shallow copy of this [PhotoUploadResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PhotoUploadResultDto copyWith({
    String? storagePath,
    String? fileName,
    int? sizeBytes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PhotoUploadResultDto',
      'storagePath': storagePath,
      'fileName': fileName,
      'sizeBytes': sizeBytes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PhotoUploadResultDto',
      'storagePath': storagePath,
      'fileName': fileName,
      'sizeBytes': sizeBytes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PhotoUploadResultDtoImpl extends PhotoUploadResultDto {
  _PhotoUploadResultDtoImpl({
    required String storagePath,
    required String fileName,
    required int sizeBytes,
  }) : super._(
         storagePath: storagePath,
         fileName: fileName,
         sizeBytes: sizeBytes,
       );

  /// Returns a shallow copy of this [PhotoUploadResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PhotoUploadResultDto copyWith({
    String? storagePath,
    String? fileName,
    int? sizeBytes,
  }) {
    return PhotoUploadResultDto(
      storagePath: storagePath ?? this.storagePath,
      fileName: fileName ?? this.fileName,
      sizeBytes: sizeBytes ?? this.sizeBytes,
    );
  }
}
