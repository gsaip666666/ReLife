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
import 'package:relife_backend_client/src/protocol/protocol.dart' as _ihlr4yg4;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'listing_card_dto.dart' as _i0d98nmf;
import 'public_user_dto.dart' as _i1ofubxa;
import 'review_dto.dart' as _ivbsl9rf;

abstract class ProviderProfileDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProviderProfileDto._({
    required this.user,
    required this.reviews,
    required this.activeListings,
  });

  factory ProviderProfileDto({
    required _i1ofubxa.PublicUserDto user,
    required List<_ivbsl9rf.ReviewDto> reviews,
    required List<_i0d98nmf.ListingCardDto> activeListings,
  }) = _ProviderProfileDtoImpl;

  factory ProviderProfileDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProviderProfileDto(
      user: _ihlr4yg4.Protocol().deserialize<_i1ofubxa.PublicUserDto>(
        jsonSerialization['user'],
      ),
      reviews: _ihlr4yg4.Protocol().deserialize<List<_ivbsl9rf.ReviewDto>>(
        jsonSerialization['reviews'],
      ),
      activeListings: _ihlr4yg4.Protocol()
          .deserialize<List<_i0d98nmf.ListingCardDto>>(
            jsonSerialization['activeListings'],
          ),
    );
  }

  _i1ofubxa.PublicUserDto user;

  List<_ivbsl9rf.ReviewDto> reviews;

  List<_i0d98nmf.ListingCardDto> activeListings;

  /// Returns a shallow copy of this [ProviderProfileDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProviderProfileDto copyWith({
    _i1ofubxa.PublicUserDto? user,
    List<_ivbsl9rf.ReviewDto>? reviews,
    List<_i0d98nmf.ListingCardDto>? activeListings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProviderProfileDto',
      'user': user.toJson(),
      'reviews': reviews.toJson(valueToJson: (v) => v.toJson()),
      'activeListings': activeListings.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProviderProfileDto',
      'user': user.toJsonForProtocol(),
      'reviews': reviews.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'activeListings': activeListings.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProviderProfileDtoImpl extends ProviderProfileDto {
  _ProviderProfileDtoImpl({
    required _i1ofubxa.PublicUserDto user,
    required List<_ivbsl9rf.ReviewDto> reviews,
    required List<_i0d98nmf.ListingCardDto> activeListings,
  }) : super._(
         user: user,
         reviews: reviews,
         activeListings: activeListings,
       );

  /// Returns a shallow copy of this [ProviderProfileDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProviderProfileDto copyWith({
    _i1ofubxa.PublicUserDto? user,
    List<_ivbsl9rf.ReviewDto>? reviews,
    List<_i0d98nmf.ListingCardDto>? activeListings,
  }) {
    return ProviderProfileDto(
      user: user ?? this.user.copyWith(),
      reviews: reviews ?? this.reviews.map((e0) => e0.copyWith()).toList(),
      activeListings:
          activeListings ??
          this.activeListings.map((e0) => e0.copyWith()).toList(),
    );
  }
}
