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
import 'component_listing.dart' as _iq5m01pi;
import 'component_spec.dart' as _ikq41oks;
import 'public_user_dto.dart' as _i1ofubxa;

abstract class ListingCardDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ListingCardDto._({
    required this.listing,
    required this.owner,
    required this.specs,
    required this.photoPaths,
    this.distanceKm,
    this.compatibilityVerdict,
    this.matchScore,
    required this.matchReasons,
  });

  factory ListingCardDto({
    required _iq5m01pi.ComponentListing listing,
    required _i1ofubxa.PublicUserDto owner,
    required List<_ikq41oks.ComponentSpec> specs,
    required List<String> photoPaths,
    double? distanceKm,
    String? compatibilityVerdict,
    int? matchScore,
    required List<String> matchReasons,
  }) = _ListingCardDtoImpl;

  factory ListingCardDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ListingCardDto(
      listing: _ihlr4yg4.Protocol().deserialize<_iq5m01pi.ComponentListing>(
        jsonSerialization['listing'],
      ),
      owner: _ihlr4yg4.Protocol().deserialize<_i1ofubxa.PublicUserDto>(
        jsonSerialization['owner'],
      ),
      specs: _ihlr4yg4.Protocol().deserialize<List<_ikq41oks.ComponentSpec>>(
        jsonSerialization['specs'],
      ),
      photoPaths: _ihlr4yg4.Protocol().deserialize<List<String>>(
        jsonSerialization['photoPaths'],
      ),
      distanceKm: (jsonSerialization['distanceKm'] as num?)?.toDouble(),
      compatibilityVerdict:
          jsonSerialization['compatibilityVerdict'] as String?,
      matchScore: jsonSerialization['matchScore'] as int?,
      matchReasons: _ihlr4yg4.Protocol().deserialize<List<String>>(
        jsonSerialization['matchReasons'],
      ),
    );
  }

  _iq5m01pi.ComponentListing listing;

  _i1ofubxa.PublicUserDto owner;

  List<_ikq41oks.ComponentSpec> specs;

  List<String> photoPaths;

  double? distanceKm;

  String? compatibilityVerdict;

  int? matchScore;

  List<String> matchReasons;

  /// Returns a shallow copy of this [ListingCardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ListingCardDto copyWith({
    _iq5m01pi.ComponentListing? listing,
    _i1ofubxa.PublicUserDto? owner,
    List<_ikq41oks.ComponentSpec>? specs,
    List<String>? photoPaths,
    double? distanceKm,
    String? compatibilityVerdict,
    int? matchScore,
    List<String>? matchReasons,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ListingCardDto',
      'listing': listing.toJson(),
      'owner': owner.toJson(),
      'specs': specs.toJson(valueToJson: (v) => v.toJson()),
      'photoPaths': photoPaths.toJson(),
      if (distanceKm != null) 'distanceKm': distanceKm,
      if (compatibilityVerdict != null)
        'compatibilityVerdict': compatibilityVerdict,
      if (matchScore != null) 'matchScore': matchScore,
      'matchReasons': matchReasons.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ListingCardDto',
      'listing': listing.toJsonForProtocol(),
      'owner': owner.toJsonForProtocol(),
      'specs': specs.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'photoPaths': photoPaths.toJson(),
      if (distanceKm != null) 'distanceKm': distanceKm,
      if (compatibilityVerdict != null)
        'compatibilityVerdict': compatibilityVerdict,
      if (matchScore != null) 'matchScore': matchScore,
      'matchReasons': matchReasons.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ListingCardDtoImpl extends ListingCardDto {
  _ListingCardDtoImpl({
    required _iq5m01pi.ComponentListing listing,
    required _i1ofubxa.PublicUserDto owner,
    required List<_ikq41oks.ComponentSpec> specs,
    required List<String> photoPaths,
    double? distanceKm,
    String? compatibilityVerdict,
    int? matchScore,
    required List<String> matchReasons,
  }) : super._(
         listing: listing,
         owner: owner,
         specs: specs,
         photoPaths: photoPaths,
         distanceKm: distanceKm,
         compatibilityVerdict: compatibilityVerdict,
         matchScore: matchScore,
         matchReasons: matchReasons,
       );

  /// Returns a shallow copy of this [ListingCardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ListingCardDto copyWith({
    _iq5m01pi.ComponentListing? listing,
    _i1ofubxa.PublicUserDto? owner,
    List<_ikq41oks.ComponentSpec>? specs,
    List<String>? photoPaths,
    Object? distanceKm = _Undefined,
    Object? compatibilityVerdict = _Undefined,
    Object? matchScore = _Undefined,
    List<String>? matchReasons,
  }) {
    return ListingCardDto(
      listing: listing ?? this.listing.copyWith(),
      owner: owner ?? this.owner.copyWith(),
      specs: specs ?? this.specs.map((e0) => e0.copyWith()).toList(),
      photoPaths: photoPaths ?? this.photoPaths.map((e0) => e0).toList(),
      distanceKm: distanceKm is double? ? distanceKm : this.distanceKm,
      compatibilityVerdict: compatibilityVerdict is String?
          ? compatibilityVerdict
          : this.compatibilityVerdict,
      matchScore: matchScore is int? ? matchScore : this.matchScore,
      matchReasons: matchReasons ?? this.matchReasons.map((e0) => e0).toList(),
    );
  }
}
