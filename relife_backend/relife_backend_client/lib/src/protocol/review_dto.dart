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

abstract class ReviewDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReviewDto._({
    required this.id,
    required this.connectionId,
    required this.reviewerId,
    required this.reviewerName,
    required this.rating,
    required this.feedback,
    required this.createdAt,
  });

  factory ReviewDto({
    required int id,
    required int connectionId,
    required int reviewerId,
    required String reviewerName,
    required int rating,
    required String feedback,
    required DateTime createdAt,
  }) = _ReviewDtoImpl;

  factory ReviewDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReviewDto(
      id: jsonSerialization['id'] as int,
      connectionId: jsonSerialization['connectionId'] as int,
      reviewerId: jsonSerialization['reviewerId'] as int,
      reviewerName: jsonSerialization['reviewerName'] as String,
      rating: jsonSerialization['rating'] as int,
      feedback: jsonSerialization['feedback'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  int connectionId;

  int reviewerId;

  String reviewerName;

  int rating;

  String feedback;

  DateTime createdAt;

  /// Returns a shallow copy of this [ReviewDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReviewDto copyWith({
    int? id,
    int? connectionId,
    int? reviewerId,
    String? reviewerName,
    int? rating,
    String? feedback,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReviewDto',
      'id': id,
      'connectionId': connectionId,
      'reviewerId': reviewerId,
      'reviewerName': reviewerName,
      'rating': rating,
      'feedback': feedback,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReviewDto',
      'id': id,
      'connectionId': connectionId,
      'reviewerId': reviewerId,
      'reviewerName': reviewerName,
      'rating': rating,
      'feedback': feedback,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ReviewDtoImpl extends ReviewDto {
  _ReviewDtoImpl({
    required int id,
    required int connectionId,
    required int reviewerId,
    required String reviewerName,
    required int rating,
    required String feedback,
    required DateTime createdAt,
  }) : super._(
         id: id,
         connectionId: connectionId,
         reviewerId: reviewerId,
         reviewerName: reviewerName,
         rating: rating,
         feedback: feedback,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ReviewDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReviewDto copyWith({
    int? id,
    int? connectionId,
    int? reviewerId,
    String? reviewerName,
    int? rating,
    String? feedback,
    DateTime? createdAt,
  }) {
    return ReviewDto(
      id: id ?? this.id,
      connectionId: connectionId ?? this.connectionId,
      reviewerId: reviewerId ?? this.reviewerId,
      reviewerName: reviewerName ?? this.reviewerName,
      rating: rating ?? this.rating,
      feedback: feedback ?? this.feedback,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
