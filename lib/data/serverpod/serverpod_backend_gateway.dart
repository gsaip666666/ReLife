import 'package:flutter/foundation.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

import '../../domain/services/relife_backend_gateway.dart';

/// Live Serverpod backend client connecting Flutter directly to the
/// PostgreSQL-backed Serverpod API (`relife_backend_server`).
class ServerpodBackendGateway implements RelifeBackendGateway {
  ServerpodBackendGateway({String? serverUrl})
      : client = Client(serverUrl ?? resolveDefaultServerUrl());

  final Client client;
  final Map<String, Uint8List?> _photoCache = {};

  static String resolveDefaultServerUrl() {
    const configured = String.fromEnvironment(
      'RELIFE_API_URL',
      defaultValue: '',
    );
    if (configured.isNotEmpty) {
      return configured.endsWith('/') ? configured : '$configured/';
    }
    if (kIsWeb) {
      return 'http://localhost:8082/';
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8082/';
    }
    return 'http://localhost:8082/';
  }

  @override
  Future<AuthResponseDto> register({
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
    String bio = '',
    String organization = '',
  }) {
    return client.auth.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
      accountIntent: accountIntent,
      locality: locality,
      city: city,
      latitude: latitude,
      longitude: longitude,
      interestsCsv: interestsCsv,
      bio: bio,
      organization: organization,
    );
  }

  @override
  Future<AuthResponseDto> signIn({
    required String email,
    required String password,
  }) {
    return client.auth.signIn(email: email, password: password);
  }

  @override
  Future<void> signOut(String token) => client.auth.signOut(token);

  @override
  Future<PublicUserDto?> me(String token) => client.auth.me(token);

  @override
  Future<String> requestVerificationCode({
    required String token,
    required String channel,
  }) {
    return client.auth.requestVerificationCode(token: token, channel: channel);
  }

  @override
  Future<PublicUserDto> verifyContactCode({
    required String token,
    required String code,
  }) {
    return client.auth.verifyContactCode(token: token, code: code);
  }

  @override
  Future<PublicUserDto> updateProfile({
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
  }) {
    return client.auth.updateProfile(
      token: token,
      name: name,
      bio: bio,
      organization: organization,
      accountIntent: accountIntent,
      locality: locality,
      city: city,
      latitude: latitude,
      longitude: longitude,
      interestsCsv: interestsCsv,
      phone: phone,
    );
  }

  @override
  Future<List<ElectronicsCategory>> getCategories() =>
      client.listing.getCategories();

  @override
  Future<PhotoUploadResultDto> uploadPhoto({
    required String token,
    required String fileName,
    required String mimeType,
    required Uint8List bytes,
  }) async {
    final result = await client.listing.uploadPhoto(
      token: token,
      fileName: fileName,
      mimeType: mimeType,
      bytes: ByteData.sublistView(bytes),
    );
    _photoCache[result.storagePath] = bytes;
    return result;
  }

  @override
  Future<Uint8List?> getPhotoBytes(String storagePath) async {
    if (_photoCache.containsKey(storagePath)) {
      return _photoCache[storagePath];
    }
    try {
      final data = await client.listing.getPhotoBytes(storagePath);
      final bytes = data?.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      _photoCache[storagePath] = bytes;
      return bytes;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<ScanSuggestionDto> analyzeScannedComponent({
    required String token,
    required String fileName,
    required String hintText,
  }) {
    return client.listing.analyzeScannedComponent(
      token: token,
      fileName: fileName,
      hintText: hintText,
    );
  }

  @override
  Future<ListingCardDto> createListing({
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
    required List<SpecInputDto> specs,
    required List<String> photoStoragePaths,
  }) {
    return client.listing.createListing(
      token: token,
      listingType: listingType,
      title: title,
      description: description,
      categoryKey: categoryKey,
      condition: condition,
      quantity: quantity,
      unit: unit,
      pricingType: pricingType,
      priceInr: priceInr,
      locality: locality,
      city: city,
      latitude: latitude,
      longitude: longitude,
      pickupNotes: pickupNotes,
      tagsCsv: tagsCsv,
      specs: specs,
      photoStoragePaths: photoStoragePaths,
    );
  }

  @override
  Future<ComponentListing> updateListingStatus({
    required String token,
    required int listingId,
    required String status,
  }) {
    return client.listing.updateListingStatus(
      token: token,
      listingId: listingId,
      status: status,
    );
  }

  @override
  Future<void> deleteListing({
    required String token,
    required int listingId,
  }) {
    return client.listing.deleteListing(token: token, listingId: listingId);
  }

  @override
  Future<List<ListingCardDto>> getMyListings(String token) =>
      client.listing.getMyListings(token: token);

  @override
  Future<ListingCardDto> getListingDetail({
    String? token,
    required int listingId,
    double? userLat,
    double? userLng,
    int? referenceRequestId,
  }) {
    return client.listing.getListingDetail(
      token: token,
      listingId: listingId,
      userLat: userLat,
      userLng: userLng,
      referenceRequestId: referenceRequestId,
    );
  }

  @override
  Future<SearchResultDto> searchListings({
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
    bool hideIncompatible = false,
    String sortBy = 'newest',
    int page = 1,
    int pageSize = 20,
  }) {
    return client.listing.searchListings(
      token: token,
      query: query,
      categoryKey: categoryKey,
      listingType: listingType,
      pricingFilter: pricingFilter,
      minPriceInr: minPriceInr,
      maxPriceInr: maxPriceInr,
      condition: condition,
      maxDistanceKm: maxDistanceKm,
      userLat: userLat,
      userLng: userLng,
      specFilters: specFilters,
      referenceRequestId: referenceRequestId,
      hideIncompatible: hideIncompatible,
      sortBy: sortBy,
      page: page,
      pageSize: pageSize,
    );
  }

  @override
  Future<ConnectionDetailDto> createConnectionRequest({
    required String token,
    required int listingId,
    required String pickupWindow,
    required String initialMessage,
  }) {
    return client.connection.createConnectionRequest(
      token: token,
      listingId: listingId,
      pickupWindow: pickupWindow,
      initialMessage: initialMessage,
    );
  }

  @override
  Future<List<ConnectionDetailDto>> listConnections(String token) =>
      client.connection.listConnections(token: token);

  @override
  Future<ConnectionDetailDto> getConnectionDetail({
    required String token,
    required int connectionId,
  }) {
    return client.connection.getConnectionDetail(
      token: token,
      connectionId: connectionId,
    );
  }

  @override
  Future<ConnectionDetailDto> respondToRequest({
    required String token,
    required int connectionId,
    required bool accept,
  }) {
    return client.connection.respondToRequest(
      token: token,
      connectionId: connectionId,
      accept: accept,
    );
  }

  @override
  Future<ConnectionDetailDto> sendMessage({
    required String token,
    required int connectionId,
    required String body,
  }) {
    return client.connection.sendMessage(
      token: token,
      connectionId: connectionId,
      body: body,
    );
  }

  @override
  Future<ConnectionDetailDto> confirmCompletion({
    required String token,
    required int connectionId,
  }) {
    return client.connection.confirmCompletion(
      token: token,
      connectionId: connectionId,
    );
  }

  @override
  Future<ConnectionDetailDto> cancelConnection({
    required String token,
    required int connectionId,
  }) {
    return client.connection.cancelConnection(
      token: token,
      connectionId: connectionId,
    );
  }

  @override
  Future<ProviderProfileDto> getProviderProfile({
    String? token,
    required int userId,
  }) {
    return client.trust.getProviderProfile(token: token, userId: userId);
  }

  @override
  Future<ReviewDto> submitReview({
    required String token,
    required int connectionId,
    required int rating,
    required String feedback,
  }) {
    return client.trust.submitReview(
      token: token,
      connectionId: connectionId,
      rating: rating,
      feedback: feedback,
    );
  }

  @override
  Future<ModerationReport> reportEntity({
    required String token,
    int? targetUserId,
    int? targetListingId,
    required String reason,
    required String details,
  }) {
    return client.trust.reportEntity(
      token: token,
      targetUserId: targetUserId,
      targetListingId: targetListingId,
      reason: reason,
      details: details,
    );
  }

  @override
  Future<void> blockUser({
    required String token,
    required int targetUserId,
  }) {
    return client.trust.blockUser(token: token, targetUserId: targetUserId);
  }

  @override
  Future<void> unblockUser({
    required String token,
    required int targetUserId,
  }) {
    return client.trust.unblockUser(token: token, targetUserId: targetUserId);
  }

  @override
  Future<List<PublicUserDto>> getBlockedUsers(String token) =>
      client.trust.getBlockedUsers(token: token);

  @override
  Future<List<ModerationReport>> getModerationQueue(String token) =>
      client.trust.getModerationQueue(token: token);

  @override
  Future<ModerationReport> resolveReport({
    required String token,
    required int reportId,
    required String action,
    required String resolutionNote,
  }) {
    return client.trust.resolveReport(
      token: token,
      reportId: reportId,
      action: action,
      resolutionNote: resolutionNote,
    );
  }

  @override
  Future<PublicUserDto> setIdentityVerified({
    required String token,
    required int targetUserId,
    required bool verified,
  }) {
    return client.trust.setIdentityVerified(
      token: token,
      targetUserId: targetUserId,
      verified: verified,
    );
  }
}
