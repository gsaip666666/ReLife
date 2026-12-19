import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/security_helper.dart';

class TrustEndpoint extends Endpoint {
  Future<ProviderProfileDto> getProviderProfile(
    Session session, {
    String? token,
    required int userId,
  }) async {
    final currentUser = await SecurityHelper.optionalUser(session, token);
    final target = await RelifeUser.db.findById(session, userId);
    if (target == null || target.isSuspended) {
      throw RelifeException(
        code: 'USER_NOT_FOUND',
        message: 'Provider profile not found.',
      );
    }

    final reviews = await ProviderReview.db.find(
      session,
      where: (t) => t.revieweeId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
    );
    final reviewerIds = reviews.map((r) => r.reviewerId).toSet();
    final reviewers = reviewerIds.isEmpty
        ? <RelifeUser>[]
        : await RelifeUser.db.find(
            session,
            where: (t) => t.id.inSet(reviewerIds),
          );
    final reviewerMap = {for (final r in reviewers) r.id!: r.name};

    final reviewDtos = reviews
        .map(
          (r) => ReviewDto(
            id: r.id!,
            connectionId: r.connectionId,
            reviewerId: r.reviewerId,
            reviewerName: reviewerMap[r.reviewerId] ?? 'RELIFE Member',
            rating: r.rating,
            feedback: r.feedback,
            createdAt: r.createdAt,
          ),
        )
        .toList();

    final listings = await ComponentListing.db.find(
      session,
      where: (t) => t.ownerId.equals(userId) & t.status.equals('active'),
      orderByList: (t) => [t.createdAt.desc()],
    );
    final listingIds = listings.map((l) => l.id!).toSet();
    final specs = listingIds.isEmpty
        ? <ComponentSpec>[]
        : await ComponentSpec.db.find(
            session,
            where: (t) => t.listingId.inSet(listingIds),
          );
    final specsByListing = <int, List<ComponentSpec>>{};
    for (final s in specs) {
      specsByListing.putIfAbsent(s.listingId, () => []).add(s);
    }
    final photos = listingIds.isEmpty
        ? <ComponentPhoto>[]
        : await ComponentPhoto.db.find(
            session,
            where: (t) => t.listingId.inSet(listingIds),
            orderBy: (t) => t.displayOrder,
          );
    final photosByListing = <int, List<String>>{};
    for (final p in photos) {
      photosByListing.putIfAbsent(p.listingId, () => []).add(p.storagePath);
    }

    final publicUser = SecurityHelper.toPublicUserDto(
      target,
      includePrivateContact: currentUser?.id == target.id,
    );

    final cards = listings
        .map(
          (l) => ListingCardDto(
            listing: l,
            owner: publicUser,
            specs: specsByListing[l.id!] ?? const [],
            photoPaths: photosByListing[l.id!] ?? const [],
            distanceKm: null,
            compatibilityVerdict: null,
            matchScore: null,
            matchReasons: const [],
          ),
        )
        .toList();

    return ProviderProfileDto(
      user: publicUser,
      reviews: reviewDtos,
      activeListings: cards,
    );
  }

  /// Submits a verified 1–5 star review strictly after a completed exchange.
  /// Enforces no self-reviews, one review per exchange per participant, and
  /// recalculates the reviewee's average rating atomically in PostgreSQL.
  Future<ReviewDto> submitReview(
    Session session, {
    required String token,
    required int connectionId,
    required int rating,
    required String feedback,
  }) async {
    final reviewer = await SecurityHelper.requireUser(session, token);
    if (rating < 1 || rating > 5) {
      throw RelifeException(
        code: 'INVALID_RATING',
        message: 'Rating must be between 1 and 5 stars.',
      );
    }

    final conn = await ConnectionRequest.db.findById(session, connectionId);
    if (conn == null) {
      throw RelifeException(
        code: 'CONNECTION_NOT_FOUND',
        message: 'Exchange record not found.',
      );
    }
    if (conn.status != 'completed') {
      throw RelifeException(
        code: 'EXCHANGE_NOT_COMPLETED',
        message: 'Ratings are only allowed after a completed exchange.',
      );
    }
    if (conn.providerId != reviewer.id && conn.requesterId != reviewer.id) {
      throw RelifeException(
        code: 'FORBIDDEN',
        message: 'Only exchange participants can submit a review.',
      );
    }

    final revieweeId =
        conn.providerId == reviewer.id ? conn.requesterId : conn.providerId;
    if (revieweeId == reviewer.id) {
      throw RelifeException(
        code: 'SELF_REVIEW_FORBIDDEN',
        message: 'You cannot review your own account.',
      );
    }

    final existing = await ProviderReview.db.findFirstRow(
      session,
      where: (t) =>
          t.connectionId.equals(connectionId) &
          t.reviewerId.equals(reviewer.id!),
    );
    if (existing != null) {
      throw RelifeException(
        code: 'DUPLICATE_REVIEW',
        message: 'You have already submitted a review for this exchange.',
      );
    }

    final now = DateTime.now().toUtc();
    final inserted = await session.db.transaction((transaction) async {
      final row = await ProviderReview.db.insertRow(
        session,
        ProviderReview(
          connectionId: connectionId,
          listingId: conn.listingId,
          reviewerId: reviewer.id!,
          revieweeId: revieweeId,
          rating: rating,
          feedback: feedback.trim(),
          createdAt: now,
        ),
        transaction: transaction,
      );

      // Recalculate exact average rating & count on the backend
      final allReviews = await ProviderReview.db.find(
        session,
        where: (t) => t.revieweeId.equals(revieweeId),
        transaction: transaction,
      );
      final sum = allReviews.fold<int>(0, (acc, r) => acc + r.rating);
      final avg = allReviews.isEmpty ? 0.0 : sum / allReviews.length;

      final reviewee = await RelifeUser.db.findById(
        session,
        revieweeId,
        transaction: transaction,
      );
      if (reviewee != null) {
        await RelifeUser.db.updateRow(
          session,
          reviewee.copyWith(
            averageRating: double.parse(avg.toStringAsFixed(2)),
            reviewCount: allReviews.length,
          ),
          transaction: transaction,
        );
      }

      return row;
    });

    return ReviewDto(
      id: inserted.id!,
      connectionId: inserted.connectionId,
      reviewerId: reviewer.id!,
      reviewerName: reviewer.name,
      rating: inserted.rating,
      feedback: inserted.feedback,
      createdAt: inserted.createdAt,
    );
  }

  Future<ModerationReport> reportEntity(
    Session session, {
    required String token,
    int? targetUserId,
    int? targetListingId,
    required String reason,
    required String details,
  }) async {
    final reporter = await SecurityHelper.requireUser(session, token);
    if (targetUserId == null && targetListingId == null) {
      throw RelifeException(
        code: 'INVALID_REPORT',
        message: 'Must specify a user or listing to report.',
      );
    }
    if (reason.trim().length < 3) {
      throw RelifeException(
        code: 'INVALID_REASON',
        message: 'Please select or enter a report reason.',
      );
    }
    final now = DateTime.now().toUtc();
    return ModerationReport.db.insertRow(
      session,
      ModerationReport(
        reporterId: reporter.id!,
        targetUserId: targetUserId,
        targetListingId: targetListingId,
        reason: reason.trim(),
        details: details.trim(),
        status: 'open',
        resolutionNote: null,
        resolvedByUserId: null,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<void> blockUser(
    Session session, {
    required String token,
    required int targetUserId,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    if (user.id == targetUserId) {
      throw RelifeException(
        code: 'INVALID_BLOCK',
        message: 'You cannot block your own account.',
      );
    }
    final existing = await BlockedUser.db.findFirstRow(
      session,
      where: (t) =>
          t.blockerId.equals(user.id!) & t.blockedUserId.equals(targetUserId),
    );
    if (existing != null) return;
    await BlockedUser.db.insertRow(
      session,
      BlockedUser(
        blockerId: user.id!,
        blockedUserId: targetUserId,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<void> unblockUser(
    Session session, {
    required String token,
    required int targetUserId,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    await BlockedUser.db.deleteWhere(
      session,
      where: (t) =>
          t.blockerId.equals(user.id!) & t.blockedUserId.equals(targetUserId),
    );
  }

  Future<List<PublicUserDto>> getBlockedUsers(
    Session session, {
    required String token,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final rows = await BlockedUser.db.find(
      session,
      where: (t) => t.blockerId.equals(user.id!),
    );
    if (rows.isEmpty) return const [];
    final ids = rows.map((r) => r.blockedUserId).toSet();
    final users = await RelifeUser.db.find(
      session,
      where: (t) => t.id.inSet(ids),
    );
    return users.map(SecurityHelper.toPublicUserDto).toList();
  }

  /// Admin-only moderation queue.
  Future<List<ModerationReport>> getModerationQueue(
    Session session, {
    required String token,
  }) async {
    await SecurityHelper.requireAdmin(session, token);
    return ModerationReport.db.find(
      session,
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  /// Admin-only report resolution (`dismiss`, `remove_listing`, `suspend_user`).
  Future<ModerationReport> resolveReport(
    Session session, {
    required String token,
    required int reportId,
    required String action,
    required String resolutionNote,
  }) async {
    final admin = await SecurityHelper.requireAdmin(session, token);
    final report = await ModerationReport.db.findById(session, reportId);
    if (report == null) {
      throw RelifeException(code: 'NOT_FOUND', message: 'Report not found.');
    }

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      if (action == 'remove_listing' && report.targetListingId != null) {
        final listing = await ComponentListing.db.findById(
          session,
          report.targetListingId!,
          transaction: transaction,
        );
        if (listing != null) {
          await ComponentListing.db.updateRow(
            session,
            listing.copyWith(status: 'unavailable', updatedAt: now),
            transaction: transaction,
          );
        }
      } else if (action == 'suspend_user' && report.targetUserId != null) {
        final user = await RelifeUser.db.findById(
          session,
          report.targetUserId!,
          transaction: transaction,
        );
        if (user != null && user.role != 'admin') {
          await RelifeUser.db.updateRow(
            session,
            user.copyWith(isSuspended: true),
            transaction: transaction,
          );
        }
      }

      return ModerationReport.db.updateRow(
        session,
        report.copyWith(
          status: action == 'dismiss' ? 'dismissed' : 'resolved',
          resolutionNote: resolutionNote.trim(),
          resolvedByUserId: admin.id!,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });
  }

  /// Admin-only identity verification grant (NEVER granted automatically).
  Future<PublicUserDto> setIdentityVerified(
    Session session, {
    required String token,
    required int targetUserId,
    required bool verified,
  }) async {
    await SecurityHelper.requireAdmin(session, token);
    final user = await RelifeUser.db.findById(session, targetUserId);
    if (user == null) {
      throw RelifeException(code: 'USER_NOT_FOUND', message: 'User not found.');
    }
    final updated = await RelifeUser.db.updateRow(
      session,
      user.copyWith(isIdentityVerified: verified),
    );
    return SecurityHelper.toPublicUserDto(updated);
  }
}
