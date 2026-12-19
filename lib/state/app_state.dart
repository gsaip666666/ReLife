import 'package:flutter/foundation.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

import '../data/local/device_location_service.dart';
import '../domain/models/electronics_specs.dart';
import '../domain/models/geo_location.dart';
import '../domain/services/location_service.dart';
import '../domain/services/media_service.dart';
import '../domain/services/relife_backend_gateway.dart';

class ScanDraftPayload {
  const ScanDraftPayload({
    required this.title,
    required this.category,
    required this.specs,
    this.imageBytes,
    this.imageFileName,
    this.uploadedStoragePath,
  });

  final String title;
  final ElectronicsCategoryType category;
  final Map<String, String> specs;
  final Uint8List? imageBytes;
  final String? imageFileName;
  final String? uploadedStoragePath;
}

/// Central application state wired directly to the live Serverpod backend.
class AppState extends ChangeNotifier {
  AppState({
    required this.api,
    required this.locationService,
    required this.mediaService,
  })  : _activeLocation = DeviceLocationService.defaultHub,
        _locationNote = 'Indiranagar, Bengaluru • Manual hub selected';

  final RelifeBackendGateway api;
  final LocationService locationService;
  final MediaService mediaService;

  String? _authToken;
  PublicUserDto? _currentUser;
  String? _pendingVerificationHint;

  GeoLocation _activeLocation;
  String _locationNote;
  bool _isLocating = false;
  bool _isAuthBusy = false;
  bool _isLoadingFeed = false;
  String? _lastError;

  int _currentTabIndex = 0;

  // Live PostgreSQL-backed feeds
  List<ListingCardDto> _nearbyListings = const [];
  List<ListingCardDto> _recentListings = const [];
  List<ListingCardDto> _myListings = const [];
  List<ConnectionDetailDto> _connections = const [];
  List<ReviewDto> _myReviews = const [];
  List<PublicUserDto> _blockedUsers = const [];

  // Discover search/filter/sort/pagination state
  String _discoverQuery = '';
  ElectronicsCategoryType? _discoverCategory;
  String? _discoverListingType; // null | 'offering' | 'requesting'
  String _discoverPricingFilter = 'all'; // 'all' | 'free' | 'paid'
  int? _discoverMinPrice;
  int? _discoverMaxPrice;
  String? _discoverCondition;
  double _discoverRadiusKm = 25;
  ListingSortOption _discoverSort = ListingSortOption.nearest;
  bool _discoverHideIncompatible = false;
  int? _discoverReferenceRequestId;
  Map<String, String> _discoverSpecFilters = {};
  List<ListingCardDto> _discoverItems = const [];
  int _discoverTotalCount = 0;
  int _discoverPage = 1;
  bool _discoverHasMore = false;
  bool _isDiscoverLoading = false;

  // Handoff from Scan screen -> Post screen
  ScanDraftPayload? _pendingScanDraft;
  String _postDefaultType = 'offering';

  String? get authToken => _authToken;
  PublicUserDto? get currentUser => _currentUser;
  bool get isAuthenticated => _authToken != null && _currentUser != null;
  bool get isAdmin => _currentUser?.role == 'admin';
  String? get pendingVerificationHint => _pendingVerificationHint;

  GeoLocation get activeLocation => _activeLocation;
  String get locationNote => _locationNote;
  bool get isLocating => _isLocating;
  bool get isAuthBusy => _isAuthBusy;
  bool get isLoadingFeed => _isLoadingFeed;
  String? get lastError => _lastError;
  int get currentTabIndex => _currentTabIndex;
  List<GeoLocation> get presetLocations => locationService.getPresetLocations();

  List<ListingCardDto> get nearbyListings => _nearbyListings;
  List<ListingCardDto> get recentListings => _recentListings;
  List<ListingCardDto> get myListings => _myListings;
  List<ListingCardDto> get myActiveRequests => _myListings
      .where(
        (l) =>
            l.listing.listingType == 'requesting' &&
            l.listing.status == 'active',
      )
      .toList();
  List<ConnectionDetailDto> get connections => _connections;
  List<ReviewDto> get myReviews => _myReviews;
  List<PublicUserDto> get blockedUsers => _blockedUsers;

  // Discover getters
  String get discoverQuery => _discoverQuery;
  ElectronicsCategoryType? get discoverCategory => _discoverCategory;
  String? get discoverListingType => _discoverListingType;
  String get discoverPricingFilter => _discoverPricingFilter;
  int? get discoverMinPrice => _discoverMinPrice;
  int? get discoverMaxPrice => _discoverMaxPrice;
  String? get discoverCondition => _discoverCondition;
  double get discoverRadiusKm => _discoverRadiusKm;
  ListingSortOption get discoverSort => _discoverSort;
  bool get discoverHideIncompatible => _discoverHideIncompatible;
  int? get discoverReferenceRequestId => _discoverReferenceRequestId;
  Map<String, String> get discoverSpecFilters =>
      Map.unmodifiable(_discoverSpecFilters);
  List<ListingCardDto> get discoverItems => _discoverItems;
  int get discoverTotalCount => _discoverTotalCount;
  bool get discoverHasMore => _discoverHasMore;
  bool get isDiscoverLoading => _isDiscoverLoading;

  ScanDraftPayload? get pendingScanDraft => _pendingScanDraft;
  String get postDefaultType => _postDefaultType;

  int get pendingIncomingCount {
    final uid = _currentUser?.id;
    if (uid == null) return 0;
    return _connections
        .where(
          (c) =>
              c.connection.providerId == uid &&
              c.connection.status == 'pending',
        )
        .length;
  }

  void clearError() {
    _lastError = null;
    notifyListeners();
  }

  void setTabIndex(int index) {
    if (_currentTabIndex == index) return;
    _currentTabIndex = index;
    notifyListeners();
    if (index == 1 && _discoverItems.isEmpty && !_isDiscoverLoading) {
      refreshDiscover();
    } else if (index == 3 && isAuthenticated) {
      refreshConnections();
    } else if (index == 4 && isAuthenticated) {
      refreshProfileData();
    }
  }

  void openPostWithType(String listingType) {
    _postDefaultType = listingType;
    _currentTabIndex = 2;
    notifyListeners();
  }

  void openDiscoverWithCategory(ElectronicsCategoryType? category) {
    _discoverCategory = category;
    _discoverSpecFilters = {};
    _currentTabIndex = 1;
    notifyListeners();
    refreshDiscover();
  }

  void openDiscoverWithQuery(String query) {
    _discoverQuery = query;
    _currentTabIndex = 1;
    notifyListeners();
    refreshDiscover();
  }

  void handoffScanToPost(ScanDraftPayload payload) {
    _pendingScanDraft = payload;
    _postDefaultType = 'offering';
    _currentTabIndex = 2;
    notifyListeners();
  }

  ScanDraftPayload? consumeScanDraft() {
    final draft = _pendingScanDraft;
    _pendingScanDraft = null;
    return draft;
  }

  String formatError(Object e) {
    if (e is RelifeException) return e.message;
    final text = e.toString();
    if (text.contains('SocketException') || text.contains('XMLHttpRequest')) {
      return 'Cannot reach RELIFE Serverpod backend. Verify the server is running on port 8082.';
    }
    return text.replaceFirst('Exception: ', '');
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    _isAuthBusy = true;
    _lastError = null;
    notifyListeners();
    try {
      final response = await api.signIn(email: email, password: password);
      _authToken = response.token;
      _currentUser = response.user;
      _pendingVerificationHint = response.verificationHint;
      _activeLocation = GeoLocation(
        latitude: response.user.latitude,
        longitude: response.user.longitude,
        locality: response.user.locality,
        city: response.user.city,
      );
      _locationNote = '${_activeLocation.displayLabel} • Profile locality';
      await refreshAll();
    } catch (e) {
      _lastError = formatError(e);
      rethrow;
    } finally {
      _isAuthBusy = false;
      notifyListeners();
    }
  }

  Future<void> register({
    required String name,
    required String email,
    String? phone,
    required String password,
    required String accountIntent,
    required GeoLocation location,
    required List<ElectronicsCategoryType> interests,
    String bio = '',
    String organization = '',
  }) async {
    _isAuthBusy = true;
    _lastError = null;
    notifyListeners();
    try {
      final response = await api.register(
        name: name,
        email: email,
        phone: phone,
        password: password,
        accountIntent: accountIntent,
        locality: location.locality,
        city: location.city,
        latitude: location.latitude,
        longitude: location.longitude,
        interestsCsv: interests.map((e) => e.key).join(','),
        bio: bio,
        organization: organization,
      );
      _authToken = response.token;
      _currentUser = response.user;
      _pendingVerificationHint = response.verificationHint;
      _activeLocation = location;
      _locationNote = '${location.displayLabel} • Registered locality';
      await refreshAll();
    } catch (e) {
      _lastError = formatError(e);
      rethrow;
    } finally {
      _isAuthBusy = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    final token = _authToken;
    if (token != null) {
      try {
        await api.signOut(token);
      } catch (_) {}
    }
    _authToken = null;
    _currentUser = null;
    _pendingVerificationHint = null;
    _connections = const [];
    _myListings = const [];
    _myReviews = const [];
    _blockedUsers = const [];
    _currentTabIndex = 0;
    notifyListeners();
  }

  Future<String> requestVerificationCode(String channel) async {
    final token = _requireToken();
    final code = await api.requestVerificationCode(
      token: token,
      channel: channel,
    );
    _pendingVerificationHint = code;
    notifyListeners();
    return code;
  }

  Future<void> verifyContactCode(String code) async {
    final token = _requireToken();
    final updated = await api.verifyContactCode(token: token, code: code);
    _currentUser = updated;
    _pendingVerificationHint = null;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String name,
    required String bio,
    required String organization,
    required String accountIntent,
    required GeoLocation location,
    required List<ElectronicsCategoryType> interests,
    String? phone,
  }) async {
    final token = _requireToken();
    final updated = await api.updateProfile(
      token: token,
      name: name,
      bio: bio,
      organization: organization,
      accountIntent: accountIntent,
      locality: location.locality,
      city: location.city,
      latitude: location.latitude,
      longitude: location.longitude,
      interestsCsv: interests.map((e) => e.key).join(','),
      phone: phone,
    );
    _currentUser = updated;
    _activeLocation = location;
    notifyListeners();
    await refreshAll();
  }

  Future<void> refreshDeviceLocation() async {
    _isLocating = true;
    notifyListeners();
    try {
      final result = await locationService.resolveCurrentLocation();
      _activeLocation = result.location;
      _locationNote = result.sourceNote;
    } finally {
      _isLocating = false;
      notifyListeners();
    }
    await Future.wait([refreshHomeFeeds(), refreshDiscover()]);
  }

  Future<void> selectPresetLocation(GeoLocation location) async {
    _activeLocation = location;
    _locationNote = '${location.displayLabel} • Manual location active';
    notifyListeners();
    await Future.wait([refreshHomeFeeds(), refreshDiscover()]);
  }

  Future<void> refreshAll() async {
    _isLoadingFeed = true;
    _lastError = null;
    notifyListeners();
    try {
      await Future.wait([
        refreshHomeFeeds(),
        refreshDiscover(),
        if (isAuthenticated) refreshConnections(),
        if (isAuthenticated) refreshProfileData(),
      ]);
    } catch (e) {
      _lastError = formatError(e);
    } finally {
      _isLoadingFeed = false;
      notifyListeners();
    }
  }

  Future<void> refreshHomeFeeds() async {
    try {
      final nearby = await api.searchListings(
        token: _authToken,
        userLat: _activeLocation.latitude,
        userLng: _activeLocation.longitude,
        sortBy: ListingSortOption.nearest.key,
        page: 1,
        pageSize: 6,
      );
      final recent = await api.searchListings(
        token: _authToken,
        userLat: _activeLocation.latitude,
        userLng: _activeLocation.longitude,
        sortBy: ListingSortOption.newest.key,
        page: 1,
        pageSize: 6,
      );
      _nearbyListings = nearby.items;
      _recentListings = recent.items;
      _lastError = null;
      notifyListeners();
    } catch (e) {
      _lastError = formatError(e);
      notifyListeners();
    }
  }

  Future<void> updateDiscoverFilters({
    String? query,
    ElectronicsCategoryType? category,
    bool clearCategory = false,
    String? listingType,
    bool clearListingType = false,
    String? pricingFilter,
    int? minPrice,
    bool clearMinPrice = false,
    int? maxPrice,
    bool clearMaxPrice = false,
    String? condition,
    bool clearCondition = false,
    double? radiusKm,
    ListingSortOption? sort,
    bool? hideIncompatible,
    int? referenceRequestId,
    bool clearReferenceRequest = false,
    Map<String, String>? specFilters,
  }) async {
    if (query != null) _discoverQuery = query;
    if (clearCategory) {
      _discoverCategory = null;
      _discoverSpecFilters = {};
    } else if (category != null) {
      if (_discoverCategory != category) {
        _discoverSpecFilters = {};
      }
      _discoverCategory = category;
    }
    if (clearListingType) {
      _discoverListingType = null;
    } else if (listingType != null) {
      _discoverListingType = listingType;
    }
    if (pricingFilter != null) _discoverPricingFilter = pricingFilter;
    if (clearMinPrice) {
      _discoverMinPrice = null;
    } else if (minPrice != null) {
      _discoverMinPrice = minPrice;
    }
    if (clearMaxPrice) {
      _discoverMaxPrice = null;
    } else if (maxPrice != null) {
      _discoverMaxPrice = maxPrice;
    }
    if (clearCondition) {
      _discoverCondition = null;
    } else if (condition != null) {
      _discoverCondition = condition;
    }
    if (radiusKm != null) _discoverRadiusKm = radiusKm;
    if (sort != null) _discoverSort = sort;
    if (hideIncompatible != null) _discoverHideIncompatible = hideIncompatible;
    if (clearReferenceRequest) {
      _discoverReferenceRequestId = null;
    } else if (referenceRequestId != null) {
      _discoverReferenceRequestId = referenceRequestId;
    }
    if (specFilters != null) {
      _discoverSpecFilters = Map<String, String>.from(specFilters);
    }

    notifyListeners();
    await refreshDiscover(loadMore: false);
  }

  Future<void> resetDiscoverFilters() async {
    _discoverQuery = '';
    _discoverCategory = null;
    _discoverListingType = null;
    _discoverPricingFilter = 'all';
    _discoverMinPrice = null;
    _discoverMaxPrice = null;
    _discoverCondition = null;
    _discoverRadiusKm = 25;
    _discoverSort = ListingSortOption.nearest;
    _discoverHideIncompatible = false;
    _discoverReferenceRequestId = null;
    _discoverSpecFilters = {};
    notifyListeners();
    await refreshDiscover(loadMore: false);
  }

  Future<void> refreshDiscover({bool loadMore = false}) async {
    if (_isDiscoverLoading) return;
    _isDiscoverLoading = true;
    final nextPage = loadMore ? _discoverPage + 1 : 1;
    notifyListeners();

    try {
      final result = await api.searchListings(
        token: _authToken,
        query: _discoverQuery.trim().isEmpty ? null : _discoverQuery.trim(),
        categoryKey: _discoverCategory?.key,
        listingType: _discoverListingType,
        pricingFilter: _discoverPricingFilter,
        minPriceInr: _discoverMinPrice,
        maxPriceInr: _discoverMaxPrice,
        condition: _discoverCondition,
        maxDistanceKm: _discoverRadiusKm,
        userLat: _activeLocation.latitude,
        userLng: _activeLocation.longitude,
        specFilters: _discoverSpecFilters.isEmpty ? null : _discoverSpecFilters,
        referenceRequestId: _discoverReferenceRequestId,
        hideIncompatible: _discoverHideIncompatible,
        sortBy: _discoverSort.key,
        page: nextPage,
        pageSize: 15,
      );

      _discoverItems =
          loadMore ? [..._discoverItems, ...result.items] : result.items;
      _discoverTotalCount = result.totalCount;
      _discoverPage = result.page;
      _discoverHasMore = result.hasMore;
      _lastError = null;
    } catch (e) {
      _lastError = formatError(e);
    } finally {
      _isDiscoverLoading = false;
      notifyListeners();
    }
  }

  Future<CapturedMedia?> captureFromCamera() => mediaService.pickFromCamera();
  Future<CapturedMedia?> pickFromGallery() => mediaService.pickFromGallery();

  Future<PhotoUploadResultDto> uploadComponentPhoto(CapturedMedia media) {
    final token = _requireToken();
    return api.uploadPhoto(
      token: token,
      fileName: media.label.isEmpty ? 'component.jpg' : media.label,
      mimeType: 'image/jpeg',
      bytes: media.bytes,
    );
  }

  Future<Uint8List?> fetchPhotoBytes(String storagePath) =>
      api.getPhotoBytes(storagePath);

  Future<ScanSuggestionDto> analyzeScan({
    required String fileName,
    required String hintText,
  }) {
    final token = _requireToken();
    return api.analyzeScannedComponent(
      token: token,
      fileName: fileName,
      hintText: hintText,
    );
  }

  Future<ListingCardDto> createListing({
    required String listingType,
    required String title,
    required String description,
    required ElectronicsCategoryType category,
    required ListingConditionType condition,
    required int quantity,
    required String unit,
    required PricingMode pricingMode,
    required int priceInr,
    required GeoLocation location,
    required String pickupNotes,
    required String tagsCsv,
    required List<SpecInputDto> specs,
    required List<String> photoStoragePaths,
  }) async {
    final token = _requireToken();
    final created = await api.createListing(
      token: token,
      listingType: listingType,
      title: title,
      description: description,
      categoryKey: category.key,
      condition: condition.key,
      quantity: quantity,
      unit: unit,
      pricingType: pricingMode.key,
      priceInr: pricingMode == PricingMode.free ? 0 : priceInr,
      locality: location.locality,
      city: location.city,
      latitude: location.latitude,
      longitude: location.longitude,
      pickupNotes: pickupNotes,
      tagsCsv: tagsCsv,
      specs: specs,
      photoStoragePaths: photoStoragePaths,
    );
    await refreshAll();
    return created;
  }

  Future<void> updateListingStatus(int listingId, String status) async {
    final token = _requireToken();
    await api.updateListingStatus(
      token: token,
      listingId: listingId,
      status: status,
    );
    await refreshAll();
  }

  Future<void> deleteListing(int listingId) async {
    final token = _requireToken();
    await api.deleteListing(token: token, listingId: listingId);
    await refreshAll();
  }

  Future<ListingCardDto> fetchListingDetail(int listingId) {
    return api.getListingDetail(
      token: _authToken,
      listingId: listingId,
      userLat: _activeLocation.latitude,
      userLng: _activeLocation.longitude,
      referenceRequestId: _discoverReferenceRequestId,
    );
  }

  Future<ConnectionDetailDto> createConnectionRequest({
    required int listingId,
    required String pickupWindow,
    required String initialMessage,
  }) async {
    final token = _requireToken();
    final created = await api.createConnectionRequest(
      token: token,
      listingId: listingId,
      pickupWindow: pickupWindow,
      initialMessage: initialMessage,
    );
    await refreshConnections();
    return created;
  }

  Future<void> refreshConnections() async {
    final token = _authToken;
    if (token == null) return;
    try {
      _connections = await api.listConnections(token);
      notifyListeners();
    } catch (e) {
      _lastError = formatError(e);
      notifyListeners();
    }
  }

  Future<ConnectionDetailDto> respondToConnection({
    required int connectionId,
    required bool accept,
  }) async {
    final token = _requireToken();
    final updated = await api.respondToRequest(
      token: token,
      connectionId: connectionId,
      accept: accept,
    );
    await refreshConnections();
    await refreshHomeFeeds();
    return updated;
  }

  Future<ConnectionDetailDto> sendConnectionMessage({
    required int connectionId,
    required String body,
  }) async {
    final token = _requireToken();
    final updated = await api.sendMessage(
      token: token,
      connectionId: connectionId,
      body: body,
    );
    await refreshConnections();
    return updated;
  }

  Future<ConnectionDetailDto> confirmExchangeCompletion(int connectionId) async {
    final token = _requireToken();
    final updated = await api.confirmCompletion(
      token: token,
      connectionId: connectionId,
    );
    await refreshAll();
    return updated;
  }

  Future<ConnectionDetailDto> cancelConnection(int connectionId) async {
    final token = _requireToken();
    final updated = await api.cancelConnection(
      token: token,
      connectionId: connectionId,
    );
    await refreshAll();
    return updated;
  }

  Future<ProviderProfileDto> fetchProviderProfile(int userId) {
    return api.getProviderProfile(token: _authToken, userId: userId);
  }

  Future<ReviewDto> submitReview({
    required int connectionId,
    required int rating,
    required String feedback,
  }) async {
    final token = _requireToken();
    final review = await api.submitReview(
      token: token,
      connectionId: connectionId,
      rating: rating,
      feedback: feedback,
    );
    await refreshConnections();
    await refreshProfileData();
    return review;
  }

  Future<void> reportEntity({
    int? targetUserId,
    int? targetListingId,
    required String reason,
    required String details,
  }) async {
    final token = _requireToken();
    await api.reportEntity(
      token: token,
      targetUserId: targetUserId,
      targetListingId: targetListingId,
      reason: reason,
      details: details,
    );
  }

  Future<void> blockUser(int targetUserId) async {
    final token = _requireToken();
    await api.blockUser(token: token, targetUserId: targetUserId);
    await refreshAll();
  }

  Future<void> unblockUser(int targetUserId) async {
    final token = _requireToken();
    await api.unblockUser(token: token, targetUserId: targetUserId);
    await refreshAll();
  }

  Future<void> refreshProfileData() async {
    final token = _authToken;
    final user = _currentUser;
    if (token == null || user == null) return;
    try {
      final refreshedMe = await api.me(token);
      if (refreshedMe != null) _currentUser = refreshedMe;
      final profile = await api.getProviderProfile(
        token: token,
        userId: user.id,
      );
      _myListings = await api.getMyListings(token);
      _myReviews = profile.reviews;
      _blockedUsers = await api.getBlockedUsers(token);
      notifyListeners();
    } catch (e) {
      _lastError = formatError(e);
      notifyListeners();
    }
  }

  String _requireToken() {
    final token = _authToken;
    if (token == null) {
      throw RelifeException(
        code: 'UNAUTHORIZED',
        message: 'Please sign in first.',
      );
    }
    return token;
  }
}
