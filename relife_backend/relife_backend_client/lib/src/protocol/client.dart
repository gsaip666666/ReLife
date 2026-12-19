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
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:relife_backend_client/src/protocol/auth_response_dto.dart'
    as _in0r3icw;
import 'package:relife_backend_client/src/protocol/component_listing.dart'
    as _iesukuph;
import 'package:relife_backend_client/src/protocol/connection_detail_dto.dart'
    as _id77z27p;
import 'package:relife_backend_client/src/protocol/electronics_category.dart'
    as _i77fgx91;
import 'package:relife_backend_client/src/protocol/greetings/greeting.dart'
    as _its1zi3d;
import 'package:relife_backend_client/src/protocol/listing_card_dto.dart'
    as _i3xfxpgh;
import 'package:relife_backend_client/src/protocol/moderation_report.dart'
    as _ibdr2ucq;
import 'package:relife_backend_client/src/protocol/photo_upload_result_dto.dart'
    as _iaykxjry;
import 'package:relife_backend_client/src/protocol/provider_profile_dto.dart'
    as _i5623glj;
import 'package:relife_backend_client/src/protocol/public_user_dto.dart'
    as _iauncrm2;
import 'package:relife_backend_client/src/protocol/review_dto.dart'
    as _i42h4hc6;
import 'package:relife_backend_client/src/protocol/scan_suggestion_dto.dart'
    as _ivtkuqym;
import 'package:relife_backend_client/src/protocol/search_result_dto.dart'
    as _iy7gz0ix;
import 'package:relife_backend_client/src/protocol/spec_input_dto.dart'
    as _iarkjb1k;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointAuth extends _isc.EndpointRef {
  EndpointAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  _ida.Future<_in0r3icw.AuthResponseDto> register({
    required String name,
    required String email,
    String? phone,
    required String password,
    required String accountIntent,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String interestsCsv,
    required String bio,
    required String organization,
  }) => caller.callServerEndpoint<_in0r3icw.AuthResponseDto>(
    'auth',
    'register',
    {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'accountIntent': accountIntent,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'interestsCsv': interestsCsv,
      'bio': bio,
      'organization': organization,
    },
  );

  _ida.Future<_in0r3icw.AuthResponseDto> signIn({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_in0r3icw.AuthResponseDto>(
    'auth',
    'signIn',
    {
      'email': email,
      'password': password,
    },
  );

  _ida.Future<void> signOut(String token) => caller.callServerEndpoint<void>(
    'auth',
    'signOut',
    {'token': token},
  );

  _ida.Future<_iauncrm2.PublicUserDto?> me(String token) =>
      caller.callServerEndpoint<_iauncrm2.PublicUserDto?>(
        'auth',
        'me',
        {'token': token},
      );

  _ida.Future<String> requestVerificationCode({
    required String token,
    required String channel,
  }) => caller.callServerEndpoint<String>(
    'auth',
    'requestVerificationCode',
    {
      'token': token,
      'channel': channel,
    },
  );

  _ida.Future<_iauncrm2.PublicUserDto> verifyContactCode({
    required String token,
    required String code,
  }) => caller.callServerEndpoint<_iauncrm2.PublicUserDto>(
    'auth',
    'verifyContactCode',
    {
      'token': token,
      'code': code,
    },
  );

  _ida.Future<_iauncrm2.PublicUserDto> updateProfile({
    required String token,
    required String name,
    required String bio,
    required String organization,
    required String accountIntent,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String interestsCsv,
    String? phone,
  }) => caller.callServerEndpoint<_iauncrm2.PublicUserDto>(
    'auth',
    'updateProfile',
    {
      'token': token,
      'name': name,
      'bio': bio,
      'organization': organization,
      'accountIntent': accountIntent,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'interestsCsv': interestsCsv,
      'phone': phone,
    },
  );
}

/// {@category Endpoint}
class EndpointConnection extends _isc.EndpointRef {
  EndpointConnection(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'connection';

  _ida.Future<_id77z27p.ConnectionDetailDto> createConnectionRequest({
    required String token,
    required int listingId,
    required String pickupWindow,
    required String initialMessage,
  }) => caller.callServerEndpoint<_id77z27p.ConnectionDetailDto>(
    'connection',
    'createConnectionRequest',
    {
      'token': token,
      'listingId': listingId,
      'pickupWindow': pickupWindow,
      'initialMessage': initialMessage,
    },
  );

  _ida.Future<List<_id77z27p.ConnectionDetailDto>> listConnections({
    required String token,
  }) => caller.callServerEndpoint<List<_id77z27p.ConnectionDetailDto>>(
    'connection',
    'listConnections',
    {'token': token},
  );

  _ida.Future<_id77z27p.ConnectionDetailDto> getConnectionDetail({
    required String token,
    required int connectionId,
  }) => caller.callServerEndpoint<_id77z27p.ConnectionDetailDto>(
    'connection',
    'getConnectionDetail',
    {
      'token': token,
      'connectionId': connectionId,
    },
  );

  _ida.Future<_id77z27p.ConnectionDetailDto> respondToRequest({
    required String token,
    required int connectionId,
    required bool accept,
  }) => caller.callServerEndpoint<_id77z27p.ConnectionDetailDto>(
    'connection',
    'respondToRequest',
    {
      'token': token,
      'connectionId': connectionId,
      'accept': accept,
    },
  );

  _ida.Future<_id77z27p.ConnectionDetailDto> sendMessage({
    required String token,
    required int connectionId,
    required String body,
  }) => caller.callServerEndpoint<_id77z27p.ConnectionDetailDto>(
    'connection',
    'sendMessage',
    {
      'token': token,
      'connectionId': connectionId,
      'body': body,
    },
  );

  /// Dual-party completion confirmation. Both provider and requester confirm
  /// handoff; once both confirm, the exchange atomically transitions to
  /// `completed`, updates the listing status, increments completed exchanges,
  /// and unlocks verified 1–5 star ratings.
  _ida.Future<_id77z27p.ConnectionDetailDto> confirmCompletion({
    required String token,
    required int connectionId,
  }) => caller.callServerEndpoint<_id77z27p.ConnectionDetailDto>(
    'connection',
    'confirmCompletion',
    {
      'token': token,
      'connectionId': connectionId,
    },
  );

  _ida.Future<_id77z27p.ConnectionDetailDto> cancelConnection({
    required String token,
    required int connectionId,
  }) => caller.callServerEndpoint<_id77z27p.ConnectionDetailDto>(
    'connection',
    'cancelConnection',
    {
      'token': token,
      'connectionId': connectionId,
    },
  );
}

/// {@category Endpoint}
class EndpointListing extends _isc.EndpointRef {
  EndpointListing(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'listing';

  _ida.Future<List<_i77fgx91.ElectronicsCategory>> getCategories() =>
      caller.callServerEndpoint<List<_i77fgx91.ElectronicsCategory>>(
        'listing',
        'getCategories',
        {},
      );

  /// Stores a component photograph persistently in Serverpod `public` storage
  /// (backed by PostgreSQL cloud storage in development / S3 in cloud).
  _ida.Future<_iaykxjry.PhotoUploadResultDto> uploadPhoto({
    required String token,
    required String fileName,
    required String mimeType,
    required _idt.ByteData bytes,
  }) => caller.callServerEndpoint<_iaykxjry.PhotoUploadResultDto>(
    'listing',
    'uploadPhoto',
    {
      'token': token,
      'fileName': fileName,
      'mimeType': mimeType,
      'bytes': bytes,
    },
  );

  /// Retrieves persistently stored component photograph bytes from Serverpod
  /// cloud/database storage.
  _ida.Future<_idt.ByteData?> getPhotoBytes(String storagePath) =>
      caller.callServerEndpoint<_idt.ByteData?>(
        'listing',
        'getPhotoBytes',
        {'storagePath': storagePath},
      );

  _ida.Future<_ivtkuqym.ScanSuggestionDto> analyzeScannedComponent({
    required String token,
    required String fileName,
    required String hintText,
  }) => caller.callServerEndpoint<_ivtkuqym.ScanSuggestionDto>(
    'listing',
    'analyzeScannedComponent',
    {
      'token': token,
      'fileName': fileName,
      'hintText': hintText,
    },
  );

  _ida.Future<_i3xfxpgh.ListingCardDto> createListing({
    required String token,
    required String listingType,
    required String title,
    required String description,
    required String categoryKey,
    required String condition,
    required int quantity,
    required String unit,
    required String pricingType,
    required int priceInr,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String pickupNotes,
    required String tagsCsv,
    required List<_iarkjb1k.SpecInputDto> specs,
    required List<String> photoStoragePaths,
  }) => caller.callServerEndpoint<_i3xfxpgh.ListingCardDto>(
    'listing',
    'createListing',
    {
      'token': token,
      'listingType': listingType,
      'title': title,
      'description': description,
      'categoryKey': categoryKey,
      'condition': condition,
      'quantity': quantity,
      'unit': unit,
      'pricingType': pricingType,
      'priceInr': priceInr,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'pickupNotes': pickupNotes,
      'tagsCsv': tagsCsv,
      'specs': specs,
      'photoStoragePaths': photoStoragePaths,
    },
  );

  _ida.Future<_iesukuph.ComponentListing> updateListingStatus({
    required String token,
    required int listingId,
    required String status,
  }) => caller.callServerEndpoint<_iesukuph.ComponentListing>(
    'listing',
    'updateListingStatus',
    {
      'token': token,
      'listingId': listingId,
      'status': status,
    },
  );

  _ida.Future<void> deleteListing({
    required String token,
    required int listingId,
  }) => caller.callServerEndpoint<void>(
    'listing',
    'deleteListing',
    {
      'token': token,
      'listingId': listingId,
    },
  );

  _ida.Future<List<_i3xfxpgh.ListingCardDto>> getMyListings({
    required String token,
  }) => caller.callServerEndpoint<List<_i3xfxpgh.ListingCardDto>>(
    'listing',
    'getMyListings',
    {'token': token},
  );

  _ida.Future<_i3xfxpgh.ListingCardDto> getListingDetail({
    String? token,
    required int listingId,
    double? userLat,
    double? userLng,
    int? referenceRequestId,
  }) => caller.callServerEndpoint<_i3xfxpgh.ListingCardDto>(
    'listing',
    'getListingDetail',
    {
      'token': token,
      'listingId': listingId,
      'userLat': userLat,
      'userLng': userLng,
      'referenceRequestId': referenceRequestId,
    },
  );

  /// Backend search, dynamic category-spec filtering, electrical compatibility
  /// matching, INR price filtering, 7-way sorting, and pagination.
  _ida.Future<_iy7gz0ix.SearchResultDto> searchListings({
    String? token,
    String? query,
    String? categoryKey,
    String? listingType,
    String? pricingFilter,
    int? minPriceInr,
    int? maxPriceInr,
    String? condition,
    double? maxDistanceKm,
    double? userLat,
    double? userLng,
    Map<String, String>? specFilters,
    int? referenceRequestId,
    required bool hideIncompatible,
    required String sortBy,
    required int page,
    required int pageSize,
  }) => caller.callServerEndpoint<_iy7gz0ix.SearchResultDto>(
    'listing',
    'searchListings',
    {
      'token': token,
      'query': query,
      'categoryKey': categoryKey,
      'listingType': listingType,
      'pricingFilter': pricingFilter,
      'minPriceInr': minPriceInr,
      'maxPriceInr': maxPriceInr,
      'condition': condition,
      'maxDistanceKm': maxDistanceKm,
      'userLat': userLat,
      'userLng': userLng,
      'specFilters': specFilters,
      'referenceRequestId': referenceRequestId,
      'hideIncompatible': hideIncompatible,
      'sortBy': sortBy,
      'page': page,
      'pageSize': pageSize,
    },
  );
}

/// {@category Endpoint}
class EndpointTrust extends _isc.EndpointRef {
  EndpointTrust(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'trust';

  _ida.Future<_i5623glj.ProviderProfileDto> getProviderProfile({
    String? token,
    required int userId,
  }) => caller.callServerEndpoint<_i5623glj.ProviderProfileDto>(
    'trust',
    'getProviderProfile',
    {
      'token': token,
      'userId': userId,
    },
  );

  /// Submits a verified 1–5 star review strictly after a completed exchange.
  /// Enforces no self-reviews, one review per exchange per participant, and
  /// recalculates the reviewee's average rating atomically in PostgreSQL.
  _ida.Future<_i42h4hc6.ReviewDto> submitReview({
    required String token,
    required int connectionId,
    required int rating,
    required String feedback,
  }) => caller.callServerEndpoint<_i42h4hc6.ReviewDto>(
    'trust',
    'submitReview',
    {
      'token': token,
      'connectionId': connectionId,
      'rating': rating,
      'feedback': feedback,
    },
  );

  _ida.Future<_ibdr2ucq.ModerationReport> reportEntity({
    required String token,
    int? targetUserId,
    int? targetListingId,
    required String reason,
    required String details,
  }) => caller.callServerEndpoint<_ibdr2ucq.ModerationReport>(
    'trust',
    'reportEntity',
    {
      'token': token,
      'targetUserId': targetUserId,
      'targetListingId': targetListingId,
      'reason': reason,
      'details': details,
    },
  );

  _ida.Future<void> blockUser({
    required String token,
    required int targetUserId,
  }) => caller.callServerEndpoint<void>(
    'trust',
    'blockUser',
    {
      'token': token,
      'targetUserId': targetUserId,
    },
  );

  _ida.Future<void> unblockUser({
    required String token,
    required int targetUserId,
  }) => caller.callServerEndpoint<void>(
    'trust',
    'unblockUser',
    {
      'token': token,
      'targetUserId': targetUserId,
    },
  );

  _ida.Future<List<_iauncrm2.PublicUserDto>> getBlockedUsers({
    required String token,
  }) => caller.callServerEndpoint<List<_iauncrm2.PublicUserDto>>(
    'trust',
    'getBlockedUsers',
    {'token': token},
  );

  /// Admin-only moderation queue.
  _ida.Future<List<_ibdr2ucq.ModerationReport>> getModerationQueue({
    required String token,
  }) => caller.callServerEndpoint<List<_ibdr2ucq.ModerationReport>>(
    'trust',
    'getModerationQueue',
    {'token': token},
  );

  /// Admin-only report resolution (`dismiss`, `remove_listing`, `suspend_user`).
  _ida.Future<_ibdr2ucq.ModerationReport> resolveReport({
    required String token,
    required int reportId,
    required String action,
    required String resolutionNote,
  }) => caller.callServerEndpoint<_ibdr2ucq.ModerationReport>(
    'trust',
    'resolveReport',
    {
      'token': token,
      'reportId': reportId,
      'action': action,
      'resolutionNote': resolutionNote,
    },
  );

  /// Admin-only identity verification grant (NEVER granted automatically).
  _ida.Future<_iauncrm2.PublicUserDto> setIdentityVerified({
    required String token,
    required int targetUserId,
    required bool verified,
  }) => caller.callServerEndpoint<_iauncrm2.PublicUserDto>(
    'trust',
    'setIdentityVerified',
    {
      'token': token,
      'targetUserId': targetUserId,
      'verified': verified,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_its1zi3d.Greeting> hello(String name) =>
      caller.callServerEndpoint<_its1zi3d.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAuth auth = EndpointAuth(this);

  late final EndpointConnection connection = EndpointConnection(this);

  late final EndpointListing listing = EndpointListing(this);

  late final EndpointTrust trust = EndpointTrust(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'auth': auth,
    'connection': connection,
    'listing': listing,
    'trust': trust,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
