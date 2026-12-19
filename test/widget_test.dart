import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:relife/app.dart';
import 'package:relife/domain/models/geo_location.dart';
import 'package:relife/domain/services/location_service.dart';
import 'package:relife/domain/services/media_service.dart';
import 'package:relife/domain/services/relife_backend_gateway.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

class _TestLocationService implements LocationService {
  @override
  List<GeoLocation> getPresetLocations() => const [
        GeoLocation(
          latitude: 12.9716,
          longitude: 77.6412,
          locality: 'Indiranagar',
          city: 'Bengaluru',
        ),
      ];

  @override
  Future<LocationResolution> resolveCurrentLocation() async {
    return const LocationResolution(
      location: GeoLocation(
        latitude: 12.9716,
        longitude: 77.6412,
        locality: 'Indiranagar',
        city: 'Bengaluru',
      ),
      sourceNote: 'Test hub',
    );
  }
}

class _TestMediaService implements MediaService {
  @override
  Future<CapturedMedia?> pickFromCamera() async => null;

  @override
  Future<CapturedMedia?> pickFromGallery() async => null;
}

class _FakeGateway implements RelifeBackendGateway {
  final PublicUserDto _user = PublicUserDto(
    id: 1,
    name: 'Maya Krishnan',
    organization: 'CircuitBench Lab',
    bio: 'Electronics engineer',
    role: 'user',
    accountIntent: 'both',
    locality: 'Indiranagar',
    city: 'Bengaluru',
    latitude: 12.9716,
    longitude: 77.6412,
    interestsCsv: 'memory_storage,power_supplies',
    isContactVerified: true,
    isIdentityVerified: false,
    averageRating: 0.0,
    reviewCount: 0,
    completedExchanges: 0,
    createdAt: DateTime(2026, 11, 1),
    authorizedEmail: 'maya@relife.in',
  );

  @override
  Future<AuthResponseDto> signIn({
    required String email,
    required String password,
  }) async {
    return AuthResponseDto(token: 'test-token', user: _user);
  }

  @override
  Future<PublicUserDto?> me(String token) async => _user;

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
  }) async {
    final item = ListingCardDto(
      listing: ComponentListing(
        id: 101,
        ownerId: 2,
        listingType: 'offering',
        status: 'active',
        title: '8 GB DDR4 3200 MHz SO-DIMM RAM',
        description: 'Tested working laptop DDR4 RAM module.',
        categoryKey: 'memory_storage',
        condition: 'like_new',
        quantity: 1,
        unit: 'module',
        pricingType: 'fixed',
        priceInr: 950,
        locality: 'Indiranagar',
        city: 'Bengaluru',
        latitude: 12.9768,
        longitude: 77.6451,
        pickupNotes: 'Evenings',
        tagsCsv: 'DDR4,8GB',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      owner: _user,
      specs: [
        ComponentSpec(
          listingId: 101,
          specKey: 'ddrGeneration',
          specLabel: 'DDR Generation',
          specValue: 'DDR4',
        ),
      ],
      photoPaths: const [],
      distanceKm: 1.2,
      compatibilityVerdict: 'exact_match',
      matchScore: 92,
      matchReasons: const ['DDR Generation matches (DDR4)'],
    );
    return SearchResultDto(
      items: [item],
      totalCount: 1,
      page: 1,
      pageSize: 20,
      hasMore: false,
    );
  }

  @override
  Future<List<ConnectionDetailDto>> listConnections(String token) async =>
      const [];

  @override
  Future<List<ListingCardDto>> getMyListings(String token) async => const [];

  @override
  Future<ProviderProfileDto> getProviderProfile({
    String? token,
    required int userId,
  }) async =>
      ProviderProfileDto(
        user: _user,
        reviews: const [],
        activeListings: const [],
      );

  @override
  Future<List<PublicUserDto>> getBlockedUsers(String token) async => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('RELIFE renders auth screen, signs in, and navigates all 5 tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      RelifeApp(
        api: _FakeGateway(),
        locationService: _TestLocationService(),
        mediaService: _TestMediaService(),
      ),
    );

    expect(find.text('RELIFE'), findsOneWidget);
    expect(find.text('Maya (Provider)'), findsOneWidget);

    await tester.ensureVisible(find.text('Maya (Provider)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Maya (Provider)'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Estimated E-Waste Diverted'), findsOneWidget);

    await tester.tap(find.text('Discover'));
    await tester.pumpAndSettle();
    expect(find.text('Discover'), findsWidgets);

    await tester.tap(find.text('Post'));
    await tester.pumpAndSettle();
    expect(find.text('Post Electronic Component'), findsOneWidget);

    await tester.tap(find.text('Connect'));
    await tester.pumpAndSettle();
    expect(find.text('Connect & Exchanges'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Profile & Trust'), findsOneWidget);
  });
}
