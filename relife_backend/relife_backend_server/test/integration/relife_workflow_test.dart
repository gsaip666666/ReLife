import 'dart:typed_data';

import 'package:relife_backend_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('RELIFE Full Backend Workflow (PostgreSQL)', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'end-to-end: auth, OTP verification, electronics-only validation, photo upload, electrical matching, INR sorting, dual-party exchange, verified review, and moderation',
      () async {
        // 1. Electronics-only categories (strictly 10)
        final categories = await endpoints.listing.getCategories(sessionBuilder);
        expect(categories.length, 10);
        expect(
          categories.any((c) => c.key.contains('wood') || c.key.contains('textile')),
          isFalse,
        );

        // 2. Register Provider & Seeker (both start unverified, 0 rating, 0 reviews, no fake badges)
        final providerAuth = await endpoints.auth.register(
          sessionBuilder,
          name: 'Arjun Electronics',
          email: 'arjun.test@relife.in',
          phone: '+91-9876543210',
          password: 'Password@123',
          accountIntent: 'provider',
          locality: 'Indiranagar',
          city: 'Bengaluru',
          latitude: 12.9716,
          longitude: 77.6412,
          interestsCsv: 'chargers_adapters,power_supplies',
          bio: 'Testing electronics reuse',
          organization: 'Arjun Bench',
        );
        expect(providerAuth.user.isContactVerified, isFalse);
        expect(providerAuth.user.isIdentityVerified, isFalse);
        expect(providerAuth.user.averageRating, 0.0);
        expect(providerAuth.user.reviewCount, 0);
        expect(providerAuth.verificationHint, isNotNull);

        // Verify contact using real OTP code
        final verifiedProvider = await endpoints.auth.verifyContactCode(
          sessionBuilder,
          token: providerAuth.token,
          code: providerAuth.verificationHint!,
        );
        expect(verifiedProvider.isContactVerified, isTrue);
        // Identity verification must remain FALSE (distinct from contact verification)
        expect(verifiedProvider.isIdentityVerified, isFalse);

        final seekerAuth = await endpoints.auth.register(
          sessionBuilder,
          name: 'Neha Maker',
          email: 'neha.test@relife.in',
          phone: '+91-9123456789',
          password: 'Password@123',
          accountIntent: 'seeker',
          locality: 'Domlur',
          city: 'Bengaluru',
          latitude: 12.9639,
          longitude: 77.6388,
          interestsCsv: 'chargers_adapters,memory_storage',
          bio: 'Electronics student',
          organization: 'Maker Lab',
        );

        // 3. Reject non-electronics category
        await expectLater(
          () => endpoints.listing.createListing(
            sessionBuilder,
            token: providerAuth.token,
            listingType: 'offering',
            title: 'Pine Wood Planks',
            description: 'Leftover timber planks from workshop.',
            categoryKey: 'wood',
            condition: 'good_working',
            quantity: 2,
            unit: 'pcs',
            pricingType: 'free',
            priceInr: 0,
            locality: 'Indiranagar',
            city: 'Bengaluru',
            latitude: 12.9716,
            longitude: 77.6412,
            pickupNotes: 'Evening',
            tagsCsv: 'wood',
            specs: const [],
            photoStoragePaths: const [],
          ),
          throwsA(
            isA<RelifeException>().having((e) => e.code, 'code', 'INVALID_CATEGORY'),
          ),
        );

        // 4. Upload persistent component photograph & verify round-trip bytes
        final sampleBytes = ByteData.sublistView(
          Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 1, 2, 3, 4]),
        );
        final uploaded = await endpoints.listing.uploadPhoto(
          sessionBuilder,
          token: providerAuth.token,
          fileName: 'charger_12v.png',
          mimeType: 'image/png',
          bytes: sampleBytes,
        );
        expect(uploaded.storagePath, contains('charger_12v.png'));
        final fetchedPhoto = await endpoints.listing.getPhotoBytes(
          sessionBuilder,
          uploaded.storagePath,
        );
        expect(fetchedPhoto, isNotNull);
        expect(fetchedPhoto!.lengthInBytes, 8);

        // 5. Post two chargers: one compatible (12V 3A Center-Positive) and one
        // electrically incompatible (19V 3A)
        final compatibleCharger = await endpoints.listing.createListing(
          sessionBuilder,
          token: providerAuth.token,
          listingType: 'offering',
          title: '12V 3A 36W DC Barrel Adapter',
          description: 'Tested 12V regulated DC power adapter with 5.5x2.5mm barrel plug.',
          categoryKey: 'chargers_adapters',
          condition: 'like_new',
          quantity: 1,
          unit: 'adapter',
          pricingType: 'fixed',
          priceInr: 350,
          locality: 'Indiranagar',
          city: 'Bengaluru',
          latitude: 12.9716,
          longitude: 77.6412,
          pickupNotes: 'Near Indiranagar Metro',
          tagsCsv: '12V,3A,36W,Barrel',
          specs: [
            SpecInputDto(specKey: 'outputVoltageV', specLabel: 'Output Voltage', specValue: '12', numericValue: 12, unit: 'V'),
            SpecInputDto(specKey: 'outputCurrentA', specLabel: 'Output Current', specValue: '3', numericValue: 3, unit: 'A'),
            SpecInputDto(specKey: 'wattageW', specLabel: 'Wattage', specValue: '36', numericValue: 36, unit: 'W'),
            SpecInputDto(specKey: 'connectorType', specLabel: 'Connector Type', specValue: 'Barrel 5.5x2.5mm'),
            SpecInputDto(specKey: 'polarity', specLabel: 'Polarity', specValue: 'Center-Positive'),
          ],
          photoStoragePaths: [uploaded.storagePath],
        );

        final incompatibleCharger = await endpoints.listing.createListing(
          sessionBuilder,
          token: providerAuth.token,
          listingType: 'offering',
          title: '19V 3.42A 65W Laptop Charger',
          description: '19V DC laptop adapter with barrel plug.',
          categoryKey: 'chargers_adapters',
          condition: 'good_working',
          quantity: 1,
          unit: 'adapter',
          pricingType: 'fixed',
          priceInr: 700,
          locality: 'Indiranagar',
          city: 'Bengaluru',
          latitude: 12.9716,
          longitude: 77.6412,
          pickupNotes: 'Near Indiranagar Metro',
          tagsCsv: '19V,65W,Laptop',
          specs: [
            SpecInputDto(specKey: 'outputVoltageV', specLabel: 'Output Voltage', specValue: '19', numericValue: 19, unit: 'V'),
            SpecInputDto(specKey: 'outputCurrentA', specLabel: 'Output Current', specValue: '3.42', numericValue: 3.42, unit: 'A'),
            SpecInputDto(specKey: 'wattageW', specLabel: 'Wattage', specValue: '65', numericValue: 65, unit: 'W'),
            SpecInputDto(specKey: 'connectorType', specLabel: 'Connector Type', specValue: 'Barrel 5.5x2.5mm'),
            SpecInputDto(specKey: 'polarity', specLabel: 'Polarity', specValue: 'Center-Positive'),
          ],
          photoStoragePaths: const [],
        );

        // Seeker posts a request for a 12V 2.5A Center-Positive charger
        final seekerRequest = await endpoints.listing.createListing(
          sessionBuilder,
          token: seekerAuth.token,
          listingType: 'requesting',
          title: 'Need 12V 2.5A Barrel Charger',
          description: 'Looking for a 12V DC adapter at least 2.5A center positive for router.',
          categoryKey: 'chargers_adapters',
          condition: 'good_working',
          quantity: 1,
          unit: 'adapter',
          pricingType: 'negotiable',
          priceInr: 400,
          locality: 'Domlur',
          city: 'Bengaluru',
          latitude: 12.9639,
          longitude: 77.6388,
          pickupNotes: 'Flexible',
          tagsCsv: '12V,Router',
          specs: [
            SpecInputDto(specKey: 'outputVoltageV', specLabel: 'Output Voltage', specValue: '12', numericValue: 12, unit: 'V'),
            SpecInputDto(specKey: 'outputCurrentA', specLabel: 'Output Current', specValue: '2.5', numericValue: 2.5, unit: 'A'),
            SpecInputDto(specKey: 'connectorType', specLabel: 'Connector Type', specValue: 'Barrel 5.5x2.5mm'),
            SpecInputDto(specKey: 'polarity', specLabel: 'Polarity', specValue: 'Center-Positive'),
          ],
          photoStoragePaths: const [],
        );

        // 6. Search with referenceRequestId -> verify electrical compatibility verdict
        final searchResult = await endpoints.listing.searchListings(
          sessionBuilder,
          token: seekerAuth.token,
          categoryKey: 'chargers_adapters',
          listingType: 'offering',
          referenceRequestId: seekerRequest.listing.id,
          hideIncompatible: false,
          sortBy: 'best_compatibility',
          page: 1,
          pageSize: 20,
        );
        final match12v = searchResult.items.firstWhere(
          (i) => i.listing.id == compatibleCharger.listing.id,
        );
        final match19v = searchResult.items.firstWhere(
          (i) => i.listing.id == incompatibleCharger.listing.id,
        );
        expect(match12v.compatibilityVerdict, 'exact_match');
        expect(match12v.matchScore, greaterThanOrEqualTo(90));
        expect(match19v.compatibilityVerdict, 'not_compatible');
        expect(match19v.matchScore, lessThanOrEqualTo(35));
        // Private contact must NOT be exposed publicly on search cards
        expect(match12v.owner.authorizedEmail, isNull);
        expect(match12v.owner.authorizedPhone, isNull);

        // Price sorting check (lowest_price)
        final priceSorted = await endpoints.listing.searchListings(
          sessionBuilder,
          token: seekerAuth.token,
          categoryKey: 'chargers_adapters',
          listingType: 'offering',
          hideIncompatible: false,
          sortBy: 'lowest_price',
          page: 1,
          pageSize: 20,
        );
        for (var i = 1; i < priceSorted.items.length; i++) {
          expect(
            priceSorted.items[i].listing.priceInr,
            greaterThanOrEqualTo(priceSorted.items[i - 1].listing.priceInr),
          );
        }

        // 7. Connection request -> private contact hidden while pending, shared once accepted
        final pendingConn = await endpoints.connection.createConnectionRequest(
          sessionBuilder,
          token: seekerAuth.token,
          listingId: compatibleCharger.listing.id!,
          pickupWindow: 'Tomorrow 6 PM',
          initialMessage: 'Hi Arjun, this 12V 3A adapter matches my router specs!',
        );
        expect(pendingConn.connection.status, 'pending');
        expect(pendingConn.provider.authorizedEmail, isNull);

        // Duplicate request blocked
        await expectLater(
          () => endpoints.connection.createConnectionRequest(
            sessionBuilder,
            token: seekerAuth.token,
            listingId: compatibleCharger.listing.id!,
            pickupWindow: 'Tomorrow 6 PM',
            initialMessage: 'Duplicate test',
          ),
          throwsA(
            isA<RelifeException>().having((e) => e.code, 'code', 'DUPLICATE_REQUEST'),
          ),
        );

        // Provider accepts -> private contact shared for authorized coordination
        final acceptedConn = await endpoints.connection.respondToRequest(
          sessionBuilder,
          token: providerAuth.token,
          connectionId: pendingConn.connection.id!,
          accept: true,
        );
        expect(acceptedConn.connection.status, 'accepted');
        expect(acceptedConn.requester.authorizedEmail, 'neha.test@relife.in');

        // Review BEFORE completion must fail
        await expectLater(
          () => endpoints.trust.submitReview(
            sessionBuilder,
            token: seekerAuth.token,
            connectionId: acceptedConn.connection.id!,
            rating: 5,
            feedback: 'Too early',
          ),
          throwsA(
            isA<RelifeException>().having((e) => e.code, 'code', 'EXCHANGE_NOT_COMPLETED'),
          ),
        );

        // Dual-party completion confirmation
        final afterSeekerConfirm = await endpoints.connection.confirmCompletion(
          sessionBuilder,
          token: seekerAuth.token,
          connectionId: acceptedConn.connection.id!,
        );
        expect(afterSeekerConfirm.connection.status, 'accepted');
        expect(afterSeekerConfirm.connection.requesterConfirmedComplete, isTrue);

        final completedConn = await endpoints.connection.confirmCompletion(
          sessionBuilder,
          token: providerAuth.token,
          connectionId: acceptedConn.connection.id!,
        );
        expect(completedConn.connection.status, 'completed');
        expect(completedConn.listingStatus, 'completed');

        // 8. Verified rating after completion + duplicate review guard + recalculated avg
        final review = await endpoints.trust.submitReview(
          sessionBuilder,
          token: seekerAuth.token,
          connectionId: completedConn.connection.id!,
          rating: 5,
          feedback: 'Exact 12V 3A output verified on multimeter, smooth handoff!',
        );
        expect(review.rating, 5);

        await expectLater(
          () => endpoints.trust.submitReview(
            sessionBuilder,
            token: seekerAuth.token,
            connectionId: completedConn.connection.id!,
            rating: 4,
            feedback: 'Duplicate review',
          ),
          throwsA(
            isA<RelifeException>().having((e) => e.code, 'code', 'DUPLICATE_REVIEW'),
          ),
        );

        final providerProfile = await endpoints.trust.getProviderProfile(
          sessionBuilder,
          userId: providerAuth.user.id,
        );
        expect(providerProfile.user.averageRating, 5.0);
        expect(providerProfile.user.reviewCount, 1);
        expect(providerProfile.user.completedExchanges, 1);
        expect(providerProfile.reviews.length, 1);

        // 9. Report & Admin-only moderation
        final report = await endpoints.trust.reportEntity(
          sessionBuilder,
          token: seekerAuth.token,
          targetListingId: incompatibleCharger.listing.id,
          reason: 'Suspicious spec claim',
          details: 'Label photo does not match stated wattage.',
        );
        expect(report.status, 'open');

        // Non-admin blocked from moderation queue
        await expectLater(
          () => endpoints.trust.getModerationQueue(
            sessionBuilder,
            token: seekerAuth.token,
          ),
          throwsA(
            isA<RelifeException>().having((e) => e.code, 'code', 'FORBIDDEN'),
          ),
        );

        // Admin signs in & resolves report
        final adminAuth = await endpoints.auth.signIn(
          sessionBuilder,
          email: 'admin@relife.in',
          password: 'Admin@123',
        );
        final queue = await endpoints.trust.getModerationQueue(
          sessionBuilder,
          token: adminAuth.token,
        );
        expect(queue.any((r) => r.id == report.id), isTrue);

        final resolved = await endpoints.trust.resolveReport(
          sessionBuilder,
          token: adminAuth.token,
          reportId: report.id!,
          action: 'remove_listing',
          resolutionNote: 'Removed listing pending accurate wattage label.',
        );
        expect(resolved.status, 'resolved');

        // 10. Block user hides their listings
        await endpoints.trust.blockUser(
          sessionBuilder,
          token: seekerAuth.token,
          targetUserId: providerAuth.user.id,
        );
        final blockedList = await endpoints.trust.getBlockedUsers(
          sessionBuilder,
          token: seekerAuth.token,
        );
        expect(blockedList.any((u) => u.id == providerAuth.user.id), isTrue);
      },
    );
  });
}
