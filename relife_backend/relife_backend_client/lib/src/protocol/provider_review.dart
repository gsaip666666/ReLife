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

abstract class ProviderReview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProviderReview._({
    this.id,
    required this.connectionId,
    required this.listingId,
    required this.reviewerId,
    required this.revieweeId,
    required this.rating,
    required this.feedback,
    required this.createdAt,
  });

  factory ProviderReview({
    int? id,
    required int connectionId,
    required int listingId,
    required int reviewerId,
    required int revieweeId,
    required int rating,
    required String feedback,
    required DateTime createdAt,
  }) = _ProviderReviewImpl;

  factory ProviderReview.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProviderReview(
      id: jsonSerialization['id'] as int?,
      connectionId: jsonSerialization['connectionId'] as int,
      listingId: jsonSerialization['listingId'] as int,
      reviewerId: jsonSerialization['reviewerId'] as int,
      revieweeId: jsonSerialization['revieweeId'] as int,
      rating: jsonSerialization['rating'] as int,
      feedback: jsonSerialization['feedback'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int connectionId;

  int listingId;

  int reviewerId;

  int revieweeId;

  int rating;

  String feedback;

  DateTime createdAt;

  /// Returns a shallow copy of this [ProviderReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProviderReview copyWith({
    int? id,
    int? connectionId,
    int? listingId,
    int? reviewerId,
    int? revieweeId,
    int? rating,
    String? feedback,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProviderReview',
      if (id != null) 'id': id,
      'connectionId': connectionId,
      'listingId': listingId,
      'reviewerId': reviewerId,
      'revieweeId': revieweeId,
      'rating': rating,
      'feedback': feedback,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProviderReview',
      if (id != null) 'id': id,
      'connectionId': connectionId,
      'listingId': listingId,
      'reviewerId': reviewerId,
      'revieweeId': revieweeId,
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

class _Undefined {}

class _ProviderReviewImpl extends ProviderReview {
  _ProviderReviewImpl({
    int? id,
    required int connectionId,
    required int listingId,
    required int reviewerId,
    required int revieweeId,
    required int rating,
    required String feedback,
    required DateTime createdAt,
  }) : super._(
         id: id,
         connectionId: connectionId,
         listingId: listingId,
         reviewerId: reviewerId,
         revieweeId: revieweeId,
         rating: rating,
         feedback: feedback,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ProviderReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProviderReview copyWith({
    Object? id = _Undefined,
    int? connectionId,
    int? listingId,
    int? reviewerId,
    int? revieweeId,
    int? rating,
    String? feedback,
    DateTime? createdAt,
  }) {
    return ProviderReview(
      id: id is int? ? id : this.id,
      connectionId: connectionId ?? this.connectionId,
      listingId: listingId ?? this.listingId,
      reviewerId: reviewerId ?? this.reviewerId,
      revieweeId: revieweeId ?? this.revieweeId,
      rating: rating ?? this.rating,
      feedback: feedback ?? this.feedback,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
