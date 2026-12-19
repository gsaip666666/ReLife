import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/security_helper.dart';

class ConnectionEndpoint extends Endpoint {
  Future<ConnectionDetailDto> createConnectionRequest(
    Session session, {
    required String token,
    required int listingId,
    required String pickupWindow,
    required String initialMessage,
  }) async {
    final requester = await SecurityHelper.requireUser(session, token);
    final listing = await ComponentListing.db.findById(session, listingId);
    if (listing == null || listing.status != 'active') {
      throw RelifeException(
        code: 'LISTING_UNAVAILABLE',
        message: 'This component listing is not active.',
      );
    }
    if (listing.ownerId == requester.id) {
      throw RelifeException(
        code: 'SELF_CONNECTION',
        message: 'You cannot send a connection request to your own listing.',
      );
    }

    // Block check
    final blocked = await BlockedUser.db.findFirstRow(
      session,
      where: (t) =>
          (t.blockerId.equals(requester.id!) &
              t.blockedUserId.equals(listing.ownerId)) |
          (t.blockerId.equals(listing.ownerId) &
              t.blockedUserId.equals(requester.id!)),
    );
    if (blocked != null) {
      throw RelifeException(
        code: 'BLOCKED',
        message: 'Connection cannot be initiated with this user.',
      );
    }

    // Prevent duplicate active requests for the same listing
    final existing = await ConnectionRequest.db.findFirstRow(
      session,
      where: (t) =>
          t.listingId.equals(listingId) &
          t.requesterId.equals(requester.id!) &
          (t.status.equals('pending') | t.status.equals('accepted')),
    );
    if (existing != null) {
      throw RelifeException(
        code: 'DUPLICATE_REQUEST',
        message: 'You already have an active connection request for this listing.',
      );
    }

    final cleanMessage = initialMessage.trim();
    if (cleanMessage.length < 3) {
      throw RelifeException(
        code: 'INVALID_MESSAGE',
        message: 'Please write a short intro message.',
      );
    }

    final now = DateTime.now().toUtc();
    final created = await session.db.transaction((transaction) async {
      final conn = await ConnectionRequest.db.insertRow(
        session,
        ConnectionRequest(
          listingId: listingId,
          providerId: listing.ownerId,
          requesterId: requester.id!,
          status: 'pending',
          pickupWindow: pickupWindow.trim().isEmpty
              ? 'Flexible — coordinate in chat'
              : pickupWindow.trim(),
          initialMessage: cleanMessage,
          providerConfirmedComplete: false,
          requesterConfirmedComplete: false,
          completedAt: null,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await ConnectionMessage.db.insertRow(
        session,
        ConnectionMessage(
          connectionId: conn.id!,
          senderId: 0,
          senderName: 'RELIFE',
          body:
              'Connection requested for "${listing.title}" • Proposed pickup: ${conn.pickupWindow}',
          isSystem: true,
          sentAt: now,
        ),
        transaction: transaction,
      );

      await ConnectionMessage.db.insertRow(
        session,
        ConnectionMessage(
          connectionId: conn.id!,
          senderId: requester.id!,
          senderName: requester.name,
          body: cleanMessage,
          isSystem: false,
          sentAt: now,
        ),
        transaction: transaction,
      );

      return conn;
    });

    return _buildDetail(session, created, requester.id!);
  }

  Future<List<ConnectionDetailDto>> listConnections(
    Session session, {
    required String token,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final rows = await ConnectionRequest.db.find(
      session,
      where: (t) =>
          t.providerId.equals(user.id!) | t.requesterId.equals(user.id!),
      orderByList: (t) => [t.updatedAt.desc()],
    );
    final list = <ConnectionDetailDto>[];
    for (final conn in rows) {
      list.add(await _buildDetail(session, conn, user.id!));
    }
    return list;
  }

  Future<ConnectionDetailDto> getConnectionDetail(
    Session session, {
    required String token,
    required int connectionId,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final conn = await ConnectionRequest.db.findById(session, connectionId);
    if (conn == null ||
        (conn.providerId != user.id && conn.requesterId != user.id)) {
      throw RelifeException(
        code: 'NOT_FOUND',
        message: 'Connection not found.',
      );
    }
    return _buildDetail(session, conn, user.id!);
  }

  Future<ConnectionDetailDto> respondToRequest(
    Session session, {
    required String token,
    required int connectionId,
    required bool accept,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final conn = await ConnectionRequest.db.findById(session, connectionId);
    if (conn == null) {
      throw RelifeException(code: 'NOT_FOUND', message: 'Request not found.');
    }
    if (conn.providerId != user.id) {
      throw RelifeException(
        code: 'FORBIDDEN',
        message: 'Only the component provider can accept or reject this request.',
      );
    }
    if (conn.status != 'pending') {
      throw RelifeException(
        code: 'INVALID_TRANSITION',
        message: 'Only pending requests can be accepted or rejected.',
      );
    }

    final now = DateTime.now().toUtc();
    final nextStatus = accept ? 'accepted' : 'rejected';

    final updated = await session.db.transaction((transaction) async {
      final saved = await ConnectionRequest.db.updateRow(
        session,
        conn.copyWith(status: nextStatus, updatedAt: now),
        transaction: transaction,
      );

      if (accept) {
        final listing = await ComponentListing.db.findById(
          session,
          conn.listingId,
          transaction: transaction,
        );
        if (listing != null && listing.status == 'active') {
          await ComponentListing.db.updateRow(
            session,
            listing.copyWith(status: 'pending', updatedAt: now),
            transaction: transaction,
          );
        }
      }

      await ConnectionMessage.db.insertRow(
        session,
        ConnectionMessage(
          connectionId: conn.id!,
          senderId: 0,
          senderName: 'RELIFE',
          body: accept
              ? '${user.name} accepted the connection. Authorized contact details are now shared for pickup coordination.'
              : '${user.name} declined this connection request.',
          isSystem: true,
          sentAt: now,
        ),
        transaction: transaction,
      );
      return saved;
    });

    return _buildDetail(session, updated, user.id!);
  }

  Future<ConnectionDetailDto> sendMessage(
    Session session, {
    required String token,
    required int connectionId,
    required String body,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final conn = await ConnectionRequest.db.findById(session, connectionId);
    if (conn == null ||
        (conn.providerId != user.id && conn.requesterId != user.id)) {
      throw RelifeException(code: 'NOT_FOUND', message: 'Connection not found.');
    }
    if (conn.status == 'rejected' || conn.status == 'cancelled') {
      throw RelifeException(
        code: 'CONNECTION_CLOSED',
        message: 'Cannot send messages on a closed connection.',
      );
    }
    final clean = body.trim();
    if (clean.isEmpty) {
      throw RelifeException(
        code: 'EMPTY_MESSAGE',
        message: 'Message cannot be empty.',
      );
    }

    final now = DateTime.now().toUtc();
    await ConnectionMessage.db.insertRow(
      session,
      ConnectionMessage(
        connectionId: conn.id!,
        senderId: user.id!,
        senderName: user.name,
        body: clean,
        isSystem: false,
        sentAt: now,
      ),
    );
    final updated = await ConnectionRequest.db.updateRow(
      session,
      conn.copyWith(updatedAt: now),
    );
    return _buildDetail(session, updated, user.id!);
  }

  /// Dual-party completion confirmation. Both provider and requester confirm
  /// handoff; once both confirm, the exchange atomically transitions to
  /// `completed`, updates the listing status, increments completed exchanges,
  /// and unlocks verified 1–5 star ratings.
  Future<ConnectionDetailDto> confirmCompletion(
    Session session, {
    required String token,
    required int connectionId,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final conn = await ConnectionRequest.db.findById(session, connectionId);
    if (conn == null ||
        (conn.providerId != user.id && conn.requesterId != user.id)) {
      throw RelifeException(code: 'NOT_FOUND', message: 'Connection not found.');
    }
    if (conn.status != 'accepted') {
      throw RelifeException(
        code: 'INVALID_TRANSITION',
        message: 'Only accepted connections can be confirmed as completed.',
      );
    }

    final isProvider = conn.providerId == user.id;
    final nextProviderConfirmed =
        isProvider ? true : conn.providerConfirmedComplete;
    final nextRequesterConfirmed =
        !isProvider ? true : conn.requesterConfirmedComplete;
    final bothConfirmed = nextProviderConfirmed && nextRequesterConfirmed;
    final now = DateTime.now().toUtc();

    final updated = await session.db.transaction((transaction) async {
      final saved = await ConnectionRequest.db.updateRow(
        session,
        conn.copyWith(
          providerConfirmedComplete: nextProviderConfirmed,
          requesterConfirmedComplete: nextRequesterConfirmed,
          status: bothConfirmed ? 'completed' : 'accepted',
          completedAt: bothConfirmed ? now : null,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await ConnectionMessage.db.insertRow(
        session,
        ConnectionMessage(
          connectionId: conn.id!,
          senderId: 0,
          senderName: 'RELIFE',
          body: bothConfirmed
              ? 'Exchange completed! Both parties confirmed handoff. You can now leave a verified rating.'
              : '${user.name} confirmed exchange completion. Waiting for the other party to confirm.',
          isSystem: true,
          sentAt: now,
        ),
        transaction: transaction,
      );

      if (bothConfirmed) {
        final listing = await ComponentListing.db.findById(
          session,
          conn.listingId,
          transaction: transaction,
        );
        if (listing != null) {
          await ComponentListing.db.updateRow(
            session,
            listing.copyWith(status: 'completed', updatedAt: now),
            transaction: transaction,
          );
        }

        final provider = await RelifeUser.db.findById(
          session,
          conn.providerId,
          transaction: transaction,
        );
        if (provider != null) {
          await RelifeUser.db.updateRow(
            session,
            provider.copyWith(
              completedExchanges: provider.completedExchanges + 1,
            ),
            transaction: transaction,
          );
        }

        final requester = await RelifeUser.db.findById(
          session,
          conn.requesterId,
          transaction: transaction,
        );
        if (requester != null) {
          await RelifeUser.db.updateRow(
            session,
            requester.copyWith(
              completedExchanges: requester.completedExchanges + 1,
            ),
            transaction: transaction,
          );
        }
      }

      return saved;
    });

    return _buildDetail(session, updated, user.id!);
  }

  Future<ConnectionDetailDto> cancelConnection(
    Session session, {
    required String token,
    required int connectionId,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final conn = await ConnectionRequest.db.findById(session, connectionId);
    if (conn == null ||
        (conn.providerId != user.id && conn.requesterId != user.id)) {
      throw RelifeException(code: 'NOT_FOUND', message: 'Connection not found.');
    }
    if (conn.status != 'pending' && conn.status != 'accepted') {
      throw RelifeException(
        code: 'INVALID_TRANSITION',
        message: 'Only pending or accepted connections can be cancelled.',
      );
    }

    final now = DateTime.now().toUtc();
    final updated = await session.db.transaction((transaction) async {
      final saved = await ConnectionRequest.db.updateRow(
        session,
        conn.copyWith(status: 'cancelled', updatedAt: now),
        transaction: transaction,
      );
      if (conn.status == 'accepted') {
        final listing = await ComponentListing.db.findById(
          session,
          conn.listingId,
          transaction: transaction,
        );
        if (listing != null && listing.status == 'pending') {
          await ComponentListing.db.updateRow(
            session,
            listing.copyWith(status: 'active', updatedAt: now),
            transaction: transaction,
          );
        }
      }
      await ConnectionMessage.db.insertRow(
        session,
        ConnectionMessage(
          connectionId: conn.id!,
          senderId: 0,
          senderName: 'RELIFE',
          body: '${user.name} cancelled the connection.',
          isSystem: true,
          sentAt: now,
        ),
        transaction: transaction,
      );
      return saved;
    });

    return _buildDetail(session, updated, user.id!);
  }

  Future<ConnectionDetailDto> _buildDetail(
    Session session,
    ConnectionRequest conn,
    int currentUserId,
  ) async {
    final listing = await ComponentListing.db.findById(session, conn.listingId);
    final provider = await RelifeUser.db.findById(session, conn.providerId);
    final requester = await RelifeUser.db.findById(session, conn.requesterId);
    final messages = await ConnectionMessage.db.find(
      session,
      where: (t) => t.connectionId.equals(conn.id!),
      orderBy: (t) => t.sentAt,
    );

    final existingReview = await ProviderReview.db.findFirstRow(
      session,
      where: (t) =>
          t.connectionId.equals(conn.id!) &
          t.reviewerId.equals(currentUserId),
    );

    // Private contact details are ONLY shared after acceptance or completion
    final shareContacts =
        conn.status == 'accepted' || conn.status == 'completed';

    return ConnectionDetailDto(
      connection: conn,
      listingTitle: listing?.title ?? 'Component Listing',
      listingCategoryKey: listing?.categoryKey ?? 'other_electronics',
      listingPricingType: listing?.pricingType ?? 'free',
      listingPriceInr: listing?.priceInr ?? 0,
      listingStatus: listing?.status ?? 'unavailable',
      provider: SecurityHelper.toPublicUserDto(
        provider!,
        includePrivateContact:
            shareContacts || provider.id == currentUserId,
      ),
      requester: SecurityHelper.toPublicUserDto(
        requester!,
        includePrivateContact:
            shareContacts || requester.id == currentUserId,
      ),
      messages: messages,
      canReview: conn.status == 'completed' && existingReview == null,
      hasReviewed: existingReview != null,
    );
  }
}
