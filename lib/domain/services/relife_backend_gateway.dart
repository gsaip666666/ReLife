import 'dart:typed_data';

import 'package:relife_backend_client/relife_backend_client.dart';

/// Backend gateway contract fulfilled by [ServerpodBackendGateway].
abstract class RelifeBackendGateway {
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
  });

  Future<AuthResponseDto> signIn({
    required String email,
    required String password,
  });

  Future<void> signOut(String token);

  Future<PublicUserDto?> me(String token);

  Future<String> requestVerificationCode({
    required String token,
    required String channel,
  });

  Future<PublicUserDto> verifyContactCode({
    required String token,
    required String code,
  });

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
  });

  Future<List<ElectronicsCategory>> getCategories();

  Future<PhotoUploadResultDto> uploadPhoto({
    required String token,
    required String fileName,
    required String mimeType,
    required Uint8List bytes,
  });

  Future<Uint8List?> getPhotoBytes(String storagePath);

  Future<ScanSuggestionDto> analyzeScannedComponent({
    required String token,
    required String fileName,
    required String hintText,
  });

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
  });

  Future<ComponentListing> updateListingStatus({
    required String token,
    required int listingId,
    required String status,
  });

  Future<void> deleteListing({
    required String token,
    required int listingId,
  });

  Future<List<ListingCardDto>> getMyListings(String token);

  Future<ListingCardDto> getListingDetail({
    String? token,
    required int listingId,
    double? userLat,
    double? userLng,
    int? referenceRequestId,
  });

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
  });

  Future<ConnectionDetailDto> createConnectionRequest({
    required String token,
    required int listingId,
    required String pickupWindow,
    required String initialMessage,
  });

  Future<List<ConnectionDetailDto>> listConnections(String token);

  Future<ConnectionDetailDto> getConnectionDetail({
    required String token,
    required int connectionId,
  });

  Future<ConnectionDetailDto> respondToRequest({
    required String token,
    required int connectionId,
    required bool accept,
  });

  Future<ConnectionDetailDto> sendMessage({
    required String token,
    required int connectionId,
    required String body,
  });

  Future<ConnectionDetailDto> confirmCompletion({
    required String token,
    required int connectionId,
  });

  Future<ConnectionDetailDto> cancelConnection({
    required String token,
    required int connectionId,
  });

  Future<ProviderProfileDto> getProviderProfile({
    String? token,
    required int userId,
  });

  Future<ReviewDto> submitReview({
    required String token,
    required int connectionId,
    required int rating,
    required String feedback,
  });

  Future<ModerationReport> reportEntity({
    required String token,
    int? targetUserId,
    int? targetListingId,
    required String reason,
    required String details,
  });

  Future<void> blockUser({
    required String token,
    required int targetUserId,
  });

  Future<void> unblockUser({
    required String token,
    required int targetUserId,
  });

  Future<List<PublicUserDto>> getBlockedUsers(String token);

  Future<List<ModerationReport>> getModerationQueue(String token);

  Future<ModerationReport> resolveReport({
    required String token,
    required int reportId,
    required String action,
    required String resolutionNote,
  });

  Future<PublicUserDto> setIdentityVerified({
    required String token,
    required int targetUserId,
    required bool verified,
  });
}
