import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/compatibility_engine.dart';
import '../services/electronics_catalog.dart';
import '../services/scan_recognizer.dart';
import '../services/security_helper.dart';

class ListingEndpoint extends Endpoint {
  Future<List<ElectronicsCategory>> getCategories(Session session) async {
    await ElectronicsCatalog.ensureBootstrapped(session);
    return ElectronicsCategory.db.find(
      session,
      orderBy: (t) => t.displayOrder,
    );
  }

  /// Stores a component photograph persistently in Serverpod `public` storage
  /// (backed by PostgreSQL cloud storage in development / S3 in cloud).
  Future<PhotoUploadResultDto> uploadPhoto(
    Session session, {
    required String token,
    required String fileName,
    required String mimeType,
    required ByteData bytes,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    if (bytes.lengthInBytes == 0 || bytes.lengthInBytes > 8 * 1024 * 1024) {
      throw RelifeException(
        code: 'INVALID_IMAGE_SIZE',
        message: 'Image must be between 1 byte and 8 MB.',
      );
    }

    final safeName = fileName
        .replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_')
        .toLowerCase();
    final uniquePath =
        'components/u${user.id}/${DateTime.now().millisecondsSinceEpoch}_$safeName';

    await session.storage.storeFile(
      storageId: 'public',
      path: uniquePath,
      byteData: bytes,
    );

    return PhotoUploadResultDto(
      storagePath: uniquePath,
      fileName: safeName,
      sizeBytes: bytes.lengthInBytes,
    );
  }

  /// Retrieves persistently stored component photograph bytes from Serverpod
  /// cloud/database storage.
  Future<ByteData?> getPhotoBytes(
    Session session,
    String storagePath,
  ) async {
    final clean = storagePath.trim();
    if (clean.isEmpty || clean.contains('..')) return null;
    return session.storage.retrieveFile(
      storageId: 'public',
      path: clean,
    );
  }

  Future<ScanSuggestionDto> analyzeScannedComponent(
    Session session, {
    required String token,
    required String fileName,
    required String hintText,
  }) async {
    await SecurityHelper.requireUser(session, token);
    return ScanRecognizer.analyze(
      fileName: fileName,
      hintText: hintText,
    );
  }

  Future<ListingCardDto> createListing(
    Session session, {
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
  }) async {
    await ElectronicsCatalog.ensureBootstrapped(session);
    final user = await SecurityHelper.requireUser(session, token);

    if (!ElectronicsCatalog.validListingTypes.contains(listingType)) {
      throw RelifeException(
        code: 'INVALID_LISTING_TYPE',
        message: 'Listing type must be offering or requesting.',
      );
    }
    if (!ElectronicsCatalog.validCategoryKeys.contains(categoryKey)) {
      throw RelifeException(
        code: 'INVALID_CATEGORY',
        message:
            'Only approved electronics categories are permitted on RELIFE.',
      );
    }
    if (!ElectronicsCatalog.validConditions.contains(condition)) {
      throw RelifeException(
        code: 'INVALID_CONDITION',
        message: 'Invalid component condition.',
      );
    }
    if (!ElectronicsCatalog.validPricingTypes.contains(pricingType)) {
      throw RelifeException(
        code: 'INVALID_PRICING',
        message: 'Pricing type must be free, fixed, or negotiable.',
      );
    }
    if (title.trim().length < 3) {
      throw RelifeException(
        code: 'INVALID_TITLE',
        message: 'Component name must be at least 3 characters.',
      );
    }
    if (description.trim().length < 8) {
      throw RelifeException(
        code: 'INVALID_DESCRIPTION',
        message: 'Please enter a descriptive specification summary.',
      );
    }
    if (quantity < 1 || quantity > 10000) {
      throw RelifeException(
        code: 'INVALID_QUANTITY',
        message: 'Quantity must be between 1 and 10,000.',
      );
    }

    final normalizedPrice = pricingType == 'free' ? 0 : priceInr;
    if (pricingType != 'free' && normalizedPrice <= 0) {
      throw RelifeException(
        code: 'INVALID_PRICE',
        message: 'Paid listings must specify a positive price in INR.',
      );
    }

    final now = DateTime.now().toUtc();
    final cleanPhotos = photoStoragePaths
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();

    final created = await session.db.transaction((transaction) async {
      final inserted = await ComponentListing.db.insertRow(
        session,
        ComponentListing(
          ownerId: user.id!,
          listingType: listingType,
          status: 'active',
          title: title.trim(),
          description: description.trim(),
          categoryKey: categoryKey,
          condition: condition,
          quantity: quantity,
          unit: unit.trim().isEmpty ? 'pcs' : unit.trim(),
          pricingType: pricingType,
          priceInr: normalizedPrice,
          locality: locality.trim().isEmpty ? user.locality : locality.trim(),
          city: city.trim().isEmpty ? user.city : city.trim(),
          latitude: latitude,
          longitude: longitude,
          pickupNotes: pickupNotes.trim().isEmpty
              ? 'Coordinate pickup after connecting.'
              : pickupNotes.trim(),
          tagsCsv: tagsCsv.trim(),
          primaryPhotoPath: cleanPhotos.isNotEmpty ? cleanPhotos.first : null,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      final savedSpecs = <ComponentSpec>[];
      for (final s in specs) {
        if (s.specKey.trim().isEmpty || s.specValue.trim().isEmpty) continue;
        final specRow = await ComponentSpec.db.insertRow(
          session,
          ComponentSpec(
            listingId: inserted.id!,
            specKey: s.specKey.trim(),
            specLabel: s.specLabel.trim(),
            specValue: s.specValue.trim(),
            numericValue: s.numericValue,
            unit: s.unit,
          ),
          transaction: transaction,
        );
        savedSpecs.add(specRow);
      }

      for (var i = 0; i < cleanPhotos.length; i++) {
        await ComponentPhoto.db.insertRow(
          session,
          ComponentPhoto(
            listingId: inserted.id!,
            storagePath: cleanPhotos[i],
            fileName: cleanPhotos[i].split('/').last,
            mimeType: 'image/jpeg',
            sizeBytes: 0,
            displayOrder: i,
            createdAt: now,
          ),
          transaction: transaction,
        );
      }

      return ListingCardDto(
        listing: inserted,
        owner: SecurityHelper.toPublicUserDto(user),
        specs: savedSpecs,
        photoPaths: cleanPhotos,
        distanceKm: 0.0,
        compatibilityVerdict: null,
        matchScore: null,
        matchReasons: const [],
      );
    });

    return created;
  }

  Future<ComponentListing> updateListingStatus(
    Session session, {
    required String token,
    required int listingId,
    required String status,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    if (!ElectronicsCatalog.validListingStatuses.contains(status)) {
      throw RelifeException(
        code: 'INVALID_STATUS',
        message: 'Invalid listing status.',
      );
    }
    final listing = await ComponentListing.db.findById(session, listingId);
    if (listing == null) {
      throw RelifeException(
        code: 'NOT_FOUND',
        message: 'Component listing not found.',
      );
    }
    if (listing.ownerId != user.id && user.role != 'admin') {
      throw RelifeException(
        code: 'FORBIDDEN',
        message: 'Only the listing owner or an admin can update this listing.',
      );
    }
    return ComponentListing.db.updateRow(
      session,
      listing.copyWith(status: status, updatedAt: DateTime.now().toUtc()),
    );
  }

  Future<void> deleteListing(
    Session session, {
    required String token,
    required int listingId,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final listing = await ComponentListing.db.findById(session, listingId);
    if (listing == null) return;
    if (listing.ownerId != user.id && user.role != 'admin') {
      throw RelifeException(
        code: 'FORBIDDEN',
        message: 'Only the listing owner or an admin can delete this listing.',
      );
    }

    await session.db.transaction((transaction) async {
      await ComponentSpec.db.deleteWhere(
        session,
        where: (t) => t.listingId.equals(listingId),
        transaction: transaction,
      );
      await ComponentPhoto.db.deleteWhere(
        session,
        where: (t) => t.listingId.equals(listingId),
        transaction: transaction,
      );
      await ComponentListing.db.deleteRow(
        session,
        listing,
        transaction: transaction,
      );
    });
  }

  Future<List<ListingCardDto>> getMyListings(
    Session session, {
    required String token,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final listings = await ComponentListing.db.find(
      session,
      where: (t) => t.ownerId.equals(user.id!),
      orderByList: (t) => [t.createdAt.desc()],
    );
    return _hydrateListings(
      session,
      listings: listings,
      userLat: user.latitude,
      userLng: user.longitude,
    );
  }

  Future<ListingCardDto> getListingDetail(
    Session session, {
    String? token,
    required int listingId,
    double? userLat,
    double? userLng,
    int? referenceRequestId,
  }) async {
    await ElectronicsCatalog.ensureBootstrapped(session);
    final currentUser = await SecurityHelper.optionalUser(session, token);
    final listing = await ComponentListing.db.findById(session, listingId);
    if (listing == null) {
      throw RelifeException(
        code: 'NOT_FOUND',
        message: 'Component listing not found.',
      );
    }

    if (currentUser != null) {
      final blocked = await _blockedUserIds(session, currentUser.id!);
      if (blocked.contains(listing.ownerId)) {
        throw RelifeException(
          code: 'BLOCKED',
          message: 'This listing is not available.',
        );
      }
    }

    final refTarget = await _resolveMatchTarget(
      session,
      currentUser: currentUser,
      categoryKey: listing.categoryKey,
      explicitSpecFilters: null,
      referenceRequestId: referenceRequestId,
    );

    final hydrated = await _hydrateListings(
      session,
      listings: [listing],
      userLat: userLat ?? currentUser?.latitude,
      userLng: userLng ?? currentUser?.longitude,
      matchCategoryKey: refTarget?.$1,
      matchSpecs: refTarget?.$2,
    );
    return hydrated.first;
  }

  /// Backend search, dynamic category-spec filtering, electrical compatibility
  /// matching, INR price filtering, 7-way sorting, and pagination.
  Future<SearchResultDto> searchListings(
    Session session, {
    String? token,
    String? query,
    String? categoryKey,
    String? listingType,
    String? pricingFilter, // 'all' | 'free' | 'paid'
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
    await ElectronicsCatalog.ensureBootstrapped(session);
    final currentUser = await SecurityHelper.optionalUser(session, token);
    final blockedIds = currentUser != null
        ? await _blockedUserIds(session, currentUser.id!)
        : <int>{};

    final safePage = page < 1 ? 1 : page;
    final safePageSize = pageSize.clamp(1, 50);

    // Reject any non-electronics category query
    if (categoryKey != null &&
        categoryKey.isNotEmpty &&
        !ElectronicsCatalog.validCategoryKeys.contains(categoryKey)) {
      return SearchResultDto(
        items: const [],
        totalCount: 0,
        page: safePage,
        pageSize: safePageSize,
        hasMore: false,
      );
    }

    final rawListings = await ComponentListing.db.find(
      session,
      where: (t) {
        Expression expr = t.status.equals('active');
        if (categoryKey != null && categoryKey.isNotEmpty) {
          expr = expr & t.categoryKey.equals(categoryKey);
        }
        if (listingType != null &&
            ElectronicsCatalog.validListingTypes.contains(listingType)) {
          expr = expr & t.listingType.equals(listingType);
        }
        if (condition != null &&
            ElectronicsCatalog.validConditions.contains(condition)) {
          expr = expr & t.condition.equals(condition);
        }
        if (pricingFilter == 'free') {
          expr = expr & t.pricingType.equals('free');
        } else if (pricingFilter == 'paid') {
          expr = expr & t.pricingType.notEquals('free');
        }
        if (minPriceInr != null && minPriceInr > 0) {
          expr = expr & (t.priceInr >= minPriceInr);
        }
        if (maxPriceInr != null && maxPriceInr >= 0) {
          expr = expr & (t.priceInr <= maxPriceInr);
        }
        return expr;
      },
      orderByList: (t) => [t.createdAt.desc()],
    );

    final lat = userLat ?? currentUser?.latitude;
    final lng = userLng ?? currentUser?.longitude;

    final refTarget = await _resolveMatchTarget(
      session,
      currentUser: currentUser,
      categoryKey: categoryKey,
      explicitSpecFilters: specFilters,
      referenceRequestId: referenceRequestId,
    );

    final hydrated = await _hydrateListings(
      session,
      listings: rawListings,
      userLat: lat,
      userLng: lng,
      matchCategoryKey: refTarget?.$1,
      matchSpecs: refTarget?.$2,
    );

    final q = (query ?? '').trim().toLowerCase();
    final cleanFilters = <String, String>{};
    if (specFilters != null) {
      for (final e in specFilters.entries) {
        if (e.value.trim().isNotEmpty) {
          cleanFilters[e.key] = e.value.trim();
        }
      }
    }

    final filtered = hydrated.where((card) {
      if (blockedIds.contains(card.listing.ownerId)) return false;

      if (maxDistanceKm != null &&
          card.distanceKm != null &&
          card.distanceKm! > maxDistanceKm) {
        return false;
      }

      if (q.isNotEmpty) {
        final specText = card.specs
            .map((s) => '${s.specLabel} ${s.specValue} ${s.unit ?? ''}')
            .join(' ');
        final haystack =
            '${card.listing.title} ${card.listing.description} ${card.listing.tagsCsv} ${card.listing.locality} ${card.owner.name} $specText'
                .toLowerCase();
        if (!haystack.contains(q)) return false;
      }

      // Enforce category-specific dynamic filters strictly
      if (cleanFilters.isNotEmpty) {
        final specMap = {for (final s in card.specs) s.specKey: s};
        for (final entry in cleanFilters.entries) {
          final cand = specMap[entry.key];
          if (cand == null) return false;
          final filterVal = entry.value.toLowerCase();
          final candVal = cand.specValue.toLowerCase();
          final filterNum = double.tryParse(filterVal);
          final candNum = cand.numericValue ?? double.tryParse(candVal);
          if (filterNum != null && candNum != null) {
            if (entry.key == 'outputVoltageV' || entry.key == 'fanSizeMm') {
              if ((candNum - filterNum).abs() > filterNum * 0.05 + 0.01) {
                return false;
              }
            } else {
              // Current, wattage, capacity, frequency: candidate >= required
              if (candNum < filterNum * 0.98) return false;
            }
          } else {
            if (!candVal.contains(filterVal) && !filterVal.contains(candVal)) {
              return false;
            }
          }
        }
      }

      if (hideIncompatible && card.compatibilityVerdict == 'not_compatible') {
        return false;
      }

      return true;
    }).toList();

    // Backend 7-way sorting
    filtered.sort((a, b) {
      switch (sortBy) {
        case 'lowest_price':
          final p = a.listing.priceInr.compareTo(b.listing.priceInr);
          return p != 0 ? p : b.listing.createdAt.compareTo(a.listing.createdAt);
        case 'highest_price':
          final p = b.listing.priceInr.compareTo(a.listing.priceInr);
          return p != 0 ? p : b.listing.createdAt.compareTo(a.listing.createdAt);
        case 'free_first':
          final aFree = a.listing.pricingType == 'free' ? 0 : 1;
          final bFree = b.listing.pricingType == 'free' ? 0 : 1;
          if (aFree != bFree) return aFree.compareTo(bFree);
          return a.listing.priceInr.compareTo(b.listing.priceInr);
        case 'highest_rated':
          final r = b.owner.averageRating.compareTo(a.owner.averageRating);
          if (r != 0) return r;
          return b.owner.reviewCount.compareTo(a.owner.reviewCount);
        case 'nearest':
          final ad = a.distanceKm ?? 999999.0;
          final bd = b.distanceKm ?? 999999.0;
          return ad.compareTo(bd);
        case 'best_compatibility':
          final av = _verdictRank(a.compatibilityVerdict);
          final bv = _verdictRank(b.compatibilityVerdict);
          if (av != bv) return bv.compareTo(av);
          final as = a.matchScore ?? -1;
          final bs = b.matchScore ?? -1;
          if (as != bs) return bs.compareTo(as);
          return (a.distanceKm ?? 9999.0).compareTo(b.distanceKm ?? 9999.0);
        case 'newest':
        default:
          return b.listing.createdAt.compareTo(a.listing.createdAt);
      }
    });

    final totalCount = filtered.length;
    final start = (safePage - 1) * safePageSize;
    final pageItems = start >= totalCount
        ? <ListingCardDto>[]
        : filtered.sublist(
            start,
            (start + safePageSize).clamp(0, totalCount),
          );

    return SearchResultDto(
      items: pageItems,
      totalCount: totalCount,
      page: safePage,
      pageSize: safePageSize,
      hasMore: start + pageItems.length < totalCount,
    );
  }

  int _verdictRank(String? verdict) {
    return switch (verdict) {
      'exact_match' => 3,
      'potentially_compatible' => 2,
      'not_compatible' => 0,
      _ => 1,
    };
  }

  Future<(String, Map<String, String>)?> _resolveMatchTarget(
    Session session, {
    required RelifeUser? currentUser,
    required String? categoryKey,
    required Map<String, String>? explicitSpecFilters,
    required int? referenceRequestId,
  }) async {
    if (referenceRequestId != null) {
      final ref = await ComponentListing.db.findById(session, referenceRequestId);
      if (ref != null) {
        final specs = await ComponentSpec.db.find(
          session,
          where: (t) => t.listingId.equals(ref.id!),
        );
        return (
          ref.categoryKey,
          {for (final s in specs) s.specKey: s.specValue},
        );
      }
    }

    if (categoryKey != null &&
        categoryKey.isNotEmpty &&
        explicitSpecFilters != null &&
        explicitSpecFilters.values.any((v) => v.trim().isNotEmpty)) {
      return (categoryKey, explicitSpecFilters);
    }

    // Check if the signed-in user has an active component request matching this category
    if (currentUser != null) {
      final userRequests = await ComponentListing.db.find(
        session,
        where: (t) {
          Expression expr = t.ownerId.equals(currentUser.id!) &
              t.listingType.equals('requesting') &
              t.status.equals('active');
          if (categoryKey != null && categoryKey.isNotEmpty) {
            expr = expr & t.categoryKey.equals(categoryKey);
          }
          return expr;
        },
        orderByList: (t) => [t.createdAt.desc()],
        limit: 1,
      );
      if (userRequests.isNotEmpty) {
        final req = userRequests.first;
        final specs = await ComponentSpec.db.find(
          session,
          where: (t) => t.listingId.equals(req.id!),
        );
        return (
          req.categoryKey,
          {for (final s in specs) s.specKey: s.specValue},
        );
      }
    }

    return null;
  }

  Future<List<ListingCardDto>> _hydrateListings(
    Session session, {
    required List<ComponentListing> listings,
    double? userLat,
    double? userLng,
    String? matchCategoryKey,
    Map<String, String>? matchSpecs,
  }) async {
    if (listings.isEmpty) return const [];

    final listingIds = listings.map((l) => l.id!).toSet();
    final ownerIds = listings.map((l) => l.ownerId).toSet();

    final owners = await RelifeUser.db.find(
      session,
      where: (t) => t.id.inSet(ownerIds),
    );
    final ownerMap = {for (final o in owners) o.id!: o};

    final allSpecs = await ComponentSpec.db.find(
      session,
      where: (t) => t.listingId.inSet(listingIds),
    );
    final specsByListing = <int, List<ComponentSpec>>{};
    for (final s in allSpecs) {
      specsByListing.putIfAbsent(s.listingId, () => []).add(s);
    }

    final allPhotos = await ComponentPhoto.db.find(
      session,
      where: (t) => t.listingId.inSet(listingIds),
      orderBy: (t) => t.displayOrder,
    );
    final photosByListing = <int, List<String>>{};
    for (final p in allPhotos) {
      photosByListing.putIfAbsent(p.listingId, () => []).add(p.storagePath);
    }

    final result = <ListingCardDto>[];
    for (final listing in listings) {
      final owner = ownerMap[listing.ownerId];
      if (owner == null || owner.isSuspended) continue;

      final specs = specsByListing[listing.id!] ?? const <ComponentSpec>[];
      final photos = photosByListing[listing.id!] ??
          (listing.primaryPhotoPath != null
              ? [listing.primaryPhotoPath!]
              : const <String>[]);

      final dist = (userLat != null && userLng != null)
          ? CompatibilityEngine.distanceKm(
              userLat,
              userLng,
              listing.latitude,
              listing.longitude,
            )
          : null;

      CompatibilityEvaluation? eval;
      if (matchCategoryKey != null &&
          matchSpecs != null &&
          listing.categoryKey == matchCategoryKey) {
        eval = CompatibilityEngine.evaluate(
          targetCategoryKey: matchCategoryKey,
          requiredSpecs: matchSpecs,
          candidate: listing,
          candidateSpecs: specs,
          distanceKm: dist,
        );
      }

      result.add(
        ListingCardDto(
          listing: listing,
          owner: SecurityHelper.toPublicUserDto(owner),
          specs: specs,
          photoPaths: photos,
          distanceKm: dist,
          compatibilityVerdict: eval?.verdict,
          matchScore: eval?.score,
          matchReasons: eval?.reasons ?? const [],
        ),
      );
    }
    return result;
  }

  Future<Set<int>> _blockedUserIds(Session session, int userId) async {
    final rows = await BlockedUser.db.find(
      session,
      where: (t) =>
          t.blockerId.equals(userId) | t.blockedUserId.equals(userId),
    );
    final blocked = <int>{};
    for (final r in rows) {
      if (r.blockerId == userId) blocked.add(r.blockedUserId);
      if (r.blockedUserId == userId) blocked.add(r.blockerId);
    }
    return blocked;
  }
}
