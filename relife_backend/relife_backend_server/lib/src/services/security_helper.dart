import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class SecurityHelper {
  SecurityHelper._();

  static final Random _secureRandom = Random.secure();

  static String generateRandomToken([int byteLength = 32]) {
    final bytes = List<int>.generate(
      byteLength,
      (_) => _secureRandom.nextInt(256),
    );
    return base64UrlEncode(bytes);
  }

  static String generateOtpCode() {
    final code = 100000 + _secureRandom.nextInt(900000);
    return code.toString();
  }

  /// Iterated salted HMAC-SHA256 key derivation (20,000 rounds).
  static String hashPassword(String password, String salt) {
    final key = utf8.encode(salt);
    List<int> digest = utf8.encode('$salt:$password');
    for (var i = 0; i < 20000; i++) {
      digest = Hmac(sha256, key).convert(digest).bytes;
    }
    return base64UrlEncode(digest);
  }

  static String hashSecret(String raw) {
    return sha256.convert(utf8.encode(raw)).toString();
  }

  static bool constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  static Future<RelifeUser?> optionalUser(
    Session session,
    String? rawToken,
  ) async {
    if (rawToken == null || rawToken.trim().isEmpty) return null;
    final tokenHash = hashSecret(rawToken.trim());
    final userSession = await UserSession.db.findFirstRow(
      session,
      where: (t) => t.tokenHash.equals(tokenHash),
    );
    if (userSession == null) return null;
    if (userSession.expiresAt.isBefore(DateTime.now().toUtc())) {
      await UserSession.db.deleteRow(session, userSession);
      return null;
    }
    final user = await RelifeUser.db.findById(session, userSession.userId);
    if (user == null || user.isSuspended) return null;
    return user;
  }

  static Future<RelifeUser> requireUser(
    Session session,
    String? rawToken,
  ) async {
    final user = await optionalUser(session, rawToken);
    if (user == null) {
      throw RelifeException(
        code: 'UNAUTHORIZED',
        message: 'Authentication required. Please sign in again.',
      );
    }
    return user;
  }

  static Future<RelifeUser> requireAdmin(
    Session session,
    String? rawToken,
  ) async {
    final user = await requireUser(session, rawToken);
    if (user.role != 'admin') {
      throw RelifeException(
        code: 'FORBIDDEN',
        message: 'Admin privileges are required for this action.',
      );
    }
    return user;
  }

  static Future<String> createSessionToken(
    Session session,
    int userId,
  ) async {
    final rawToken = generateRandomToken(32);
    final now = DateTime.now().toUtc();
    await UserSession.db.insertRow(
      session,
      UserSession(
        userId: userId,
        tokenHash: hashSecret(rawToken),
        expiresAt: now.add(const Duration(days: 14)),
        createdAt: now,
      ),
    );
    return rawToken;
  }

  /// Converts a server-only [RelifeUser] into a safe [PublicUserDto].
  /// Private email & phone are NEVER included unless [includePrivateContact] is
  /// explicitly authorized (own profile or accepted/completed connection).
  static PublicUserDto toPublicUserDto(
    RelifeUser user, {
    bool includePrivateContact = false,
  }) {
    return PublicUserDto(
      id: user.id!,
      name: user.name,
      organization: user.organization,
      bio: user.bio,
      role: user.role,
      accountIntent: user.accountIntent,
      locality: user.locality,
      city: user.city,
      latitude: user.latitude,
      longitude: user.longitude,
      interestsCsv: user.interestsCsv,
      isContactVerified: user.isContactVerified,
      isIdentityVerified: user.isIdentityVerified,
      averageRating: user.averageRating,
      reviewCount: user.reviewCount,
      completedExchanges: user.completedExchanges,
      createdAt: user.createdAt,
      authorizedEmail: includePrivateContact ? user.email : null,
      authorizedPhone: includePrivateContact ? user.phone : null,
    );
  }
}
