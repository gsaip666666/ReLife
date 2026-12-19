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
import 'connection_message.dart' as _i6b19ode;
import 'connection_request.dart' as _iz5lkuxs;
import 'public_user_dto.dart' as _i1ofubxa;

abstract class ConnectionDetailDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConnectionDetailDto._({
    required this.connection,
    required this.listingTitle,
    required this.listingCategoryKey,
    required this.listingPricingType,
    required this.listingPriceInr,
    required this.listingStatus,
    required this.provider,
    required this.requester,
    required this.messages,
    required this.canReview,
    required this.hasReviewed,
  });

  factory ConnectionDetailDto({
    required _iz5lkuxs.ConnectionRequest connection,
    required String listingTitle,
    required String listingCategoryKey,
    required String listingPricingType,
    required int listingPriceInr,
    required String listingStatus,
    required _i1ofubxa.PublicUserDto provider,
    required _i1ofubxa.PublicUserDto requester,
    required List<_i6b19ode.ConnectionMessage> messages,
    required bool canReview,
    required bool hasReviewed,
  }) = _ConnectionDetailDtoImpl;

  factory ConnectionDetailDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConnectionDetailDto(
      connection: _ihlr4yg4.Protocol().deserialize<_iz5lkuxs.ConnectionRequest>(
        jsonSerialization['connection'],
      ),
      listingTitle: jsonSerialization['listingTitle'] as String,
      listingCategoryKey: jsonSerialization['listingCategoryKey'] as String,
      listingPricingType: jsonSerialization['listingPricingType'] as String,
      listingPriceInr: jsonSerialization['listingPriceInr'] as int,
      listingStatus: jsonSerialization['listingStatus'] as String,
      provider: _ihlr4yg4.Protocol().deserialize<_i1ofubxa.PublicUserDto>(
        jsonSerialization['provider'],
      ),
      requester: _ihlr4yg4.Protocol().deserialize<_i1ofubxa.PublicUserDto>(
        jsonSerialization['requester'],
      ),
      messages: _ihlr4yg4.Protocol()
          .deserialize<List<_i6b19ode.ConnectionMessage>>(
            jsonSerialization['messages'],
          ),
      canReview: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['canReview'],
      ),
      hasReviewed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasReviewed'],
      ),
    );
  }

  _iz5lkuxs.ConnectionRequest connection;

  String listingTitle;

  String listingCategoryKey;

  String listingPricingType;

  int listingPriceInr;

  String listingStatus;

  _i1ofubxa.PublicUserDto provider;

  _i1ofubxa.PublicUserDto requester;

  List<_i6b19ode.ConnectionMessage> messages;

  bool canReview;

  bool hasReviewed;

  /// Returns a shallow copy of this [ConnectionDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConnectionDetailDto copyWith({
    _iz5lkuxs.ConnectionRequest? connection,
    String? listingTitle,
    String? listingCategoryKey,
    String? listingPricingType,
    int? listingPriceInr,
    String? listingStatus,
    _i1ofubxa.PublicUserDto? provider,
    _i1ofubxa.PublicUserDto? requester,
    List<_i6b19ode.ConnectionMessage>? messages,
    bool? canReview,
    bool? hasReviewed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConnectionDetailDto',
      'connection': connection.toJson(),
      'listingTitle': listingTitle,
      'listingCategoryKey': listingCategoryKey,
      'listingPricingType': listingPricingType,
      'listingPriceInr': listingPriceInr,
      'listingStatus': listingStatus,
      'provider': provider.toJson(),
      'requester': requester.toJson(),
      'messages': messages.toJson(valueToJson: (v) => v.toJson()),
      'canReview': canReview,
      'hasReviewed': hasReviewed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConnectionDetailDto',
      'connection': connection.toJsonForProtocol(),
      'listingTitle': listingTitle,
      'listingCategoryKey': listingCategoryKey,
      'listingPricingType': listingPricingType,
      'listingPriceInr': listingPriceInr,
      'listingStatus': listingStatus,
      'provider': provider.toJsonForProtocol(),
      'requester': requester.toJsonForProtocol(),
      'messages': messages.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'canReview': canReview,
      'hasReviewed': hasReviewed,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ConnectionDetailDtoImpl extends ConnectionDetailDto {
  _ConnectionDetailDtoImpl({
    required _iz5lkuxs.ConnectionRequest connection,
    required String listingTitle,
    required String listingCategoryKey,
    required String listingPricingType,
    required int listingPriceInr,
    required String listingStatus,
    required _i1ofubxa.PublicUserDto provider,
    required _i1ofubxa.PublicUserDto requester,
    required List<_i6b19ode.ConnectionMessage> messages,
    required bool canReview,
    required bool hasReviewed,
  }) : super._(
         connection: connection,
         listingTitle: listingTitle,
         listingCategoryKey: listingCategoryKey,
         listingPricingType: listingPricingType,
         listingPriceInr: listingPriceInr,
         listingStatus: listingStatus,
         provider: provider,
         requester: requester,
         messages: messages,
         canReview: canReview,
         hasReviewed: hasReviewed,
       );

  /// Returns a shallow copy of this [ConnectionDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConnectionDetailDto copyWith({
    _iz5lkuxs.ConnectionRequest? connection,
    String? listingTitle,
    String? listingCategoryKey,
    String? listingPricingType,
    int? listingPriceInr,
    String? listingStatus,
    _i1ofubxa.PublicUserDto? provider,
    _i1ofubxa.PublicUserDto? requester,
    List<_i6b19ode.ConnectionMessage>? messages,
    bool? canReview,
    bool? hasReviewed,
  }) {
    return ConnectionDetailDto(
      connection: connection ?? this.connection.copyWith(),
      listingTitle: listingTitle ?? this.listingTitle,
      listingCategoryKey: listingCategoryKey ?? this.listingCategoryKey,
      listingPricingType: listingPricingType ?? this.listingPricingType,
      listingPriceInr: listingPriceInr ?? this.listingPriceInr,
      listingStatus: listingStatus ?? this.listingStatus,
      provider: provider ?? this.provider.copyWith(),
      requester: requester ?? this.requester.copyWith(),
      messages: messages ?? this.messages.map((e0) => e0.copyWith()).toList(),
      canReview: canReview ?? this.canReview,
      hasReviewed: hasReviewed ?? this.hasReviewed,
    );
  }
}
