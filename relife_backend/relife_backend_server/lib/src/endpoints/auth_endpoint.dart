import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/electronics_catalog.dart';
import '../services/security_helper.dart';

class AuthEndpoint extends Endpoint {
  Future<AuthResponseDto> register(
    Session session, {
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
  }) async {
    await ElectronicsCatalog.ensureBootstrapped(session);

    final cleanName = name.trim();
    final cleanEmail = email.trim().toLowerCase();
    final cleanPhone = phone?.trim();

    if (cleanName.length < 2) {
      throw RelifeException(
        code: 'INVALID_NAME',
        message: 'Name must be at least 2 characters.',
      );
    }
    if (!cleanEmail.contains('@') || !cleanEmail.contains('.')) {
      throw RelifeException(
        code: 'INVALID_EMAIL',
        message: 'Please provide a valid email address.',
      );
    }
    if (password.length < 6) {
      throw RelifeException(
        code: 'WEAK_PASSWORD',
        message: 'Password must be at least 6 characters.',
      );
    }

    final existing = await RelifeUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (existing != null) {
      throw RelifeException(
        code: 'EMAIL_EXISTS',
        message: 'An account with this email already exists.',
      );
    }

    // Filter interests strictly to valid electronics categories
    final validInterests = interestsCsv
        .split(',')
        .map((e) => e.trim())
        .where(ElectronicsCatalog.validCategoryKeys.contains)
        .toSet()
        .join(',');

    final salt = SecurityHelper.generateRandomToken(16);
    final hash = SecurityHelper.hashPassword(password, salt);
    final now = DateTime.now().toUtc();

    final created = await RelifeUser.db.insertRow(
      session,
      RelifeUser(
        email: cleanEmail,
        phone: (cleanPhone == null || cleanPhone.isEmpty) ? null : cleanPhone,
        passwordHash: hash,
        passwordSalt: salt,
        name: cleanName,
        bio: bio.trim(),
        organization: organization.trim(),
        role: 'user',
        accountIntent:
            const {'both', 'provider', 'seeker'}.contains(accountIntent)
                ? accountIntent
                : 'both',
        locality: locality.trim().isEmpty ? 'Indiranagar' : locality.trim(),
        city: city.trim().isEmpty ? 'Bengaluru' : city.trim(),
        latitude: latitude,
        longitude: longitude,
        interestsCsv: validInterests.isEmpty
            ? 'memory_storage,power_supplies'
            : validInterests,
        isContactVerified: false,
        isIdentityVerified: false,
        averageRating: 0.0,
        reviewCount: 0,
        completedExchanges: 0,
        isSuspended: false,
        createdAt: now,
      ),
    );

    final otpCode = SecurityHelper.generateOtpCode();
    await UserVerification.db.insertRow(
      session,
      UserVerification(
        userId: created.id!,
        channel: 'email',
        target: cleanEmail,
        codeHash: SecurityHelper.hashSecret(otpCode),
        expiresAt: now.add(const Duration(minutes: 15)),
        verifiedAt: null,
        attempts: 0,
        createdAt: now,
      ),
    );

    final token = await SecurityHelper.createSessionToken(session, created.id!);
    session.log(
      'RELIFE contact verification code issued for user ${created.id} ($cleanEmail): $otpCode',
    );

    return AuthResponseDto(
      token: token,
      user: SecurityHelper.toPublicUserDto(
        created,
        includePrivateContact: true,
      ),
      verificationHint: otpCode,
    );
  }

  Future<AuthResponseDto> signIn(
    Session session, {
    required String email,
    required String password,
  }) async {
    await ElectronicsCatalog.ensureBootstrapped(session);

    final cleanEmail = email.trim().toLowerCase();
    final user = await RelifeUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (user == null) {
      throw RelifeException(
        code: 'INVALID_CREDENTIALS',
        message: 'Invalid email or password.',
      );
    }
    if (user.isSuspended) {
      throw RelifeException(
        code: 'ACCOUNT_SUSPENDED',
        message: 'This account has been suspended by moderation.',
      );
    }

    final expected = SecurityHelper.hashPassword(password, user.passwordSalt);
    if (!SecurityHelper.constantTimeEquals(expected, user.passwordHash)) {
      throw RelifeException(
        code: 'INVALID_CREDENTIALS',
        message: 'Invalid email or password.',
      );
    }

    final token = await SecurityHelper.createSessionToken(session, user.id!);
    return AuthResponseDto(
      token: token,
      user: SecurityHelper.toPublicUserDto(
        user,
        includePrivateContact: true,
      ),
    );
  }

  Future<void> signOut(Session session, String token) async {
    final tokenHash = SecurityHelper.hashSecret(token.trim());
    await UserSession.db.deleteWhere(
      session,
      where: (t) => t.tokenHash.equals(tokenHash),
    );
  }

  Future<PublicUserDto?> me(Session session, String token) async {
    final user = await SecurityHelper.optionalUser(session, token);
    if (user == null) return null;
    return SecurityHelper.toPublicUserDto(user, includePrivateContact: true);
  }

  Future<String> requestVerificationCode(
    Session session, {
    required String token,
    required String channel,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final usePhone = channel == 'phone' &&
        user.phone != null &&
        user.phone!.trim().isNotEmpty;
    final target = usePhone ? user.phone! : user.email;
    final otpCode = SecurityHelper.generateOtpCode();
    final now = DateTime.now().toUtc();

    await UserVerification.db.insertRow(
      session,
      UserVerification(
        userId: user.id!,
        channel: usePhone ? 'phone' : 'email',
        target: target,
        codeHash: SecurityHelper.hashSecret(otpCode),
        expiresAt: now.add(const Duration(minutes: 15)),
        verifiedAt: null,
        attempts: 0,
        createdAt: now,
      ),
    );

    session.log(
      'RELIFE verification code issued for ${usePhone ? 'phone' : 'email'} ($target): $otpCode',
    );
    return otpCode;
  }

  Future<PublicUserDto> verifyContactCode(
    Session session, {
    required String token,
    required String code,
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    final latest = await UserVerification.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderByList: (t) => [t.createdAt.desc()],
    );
    if (latest == null) {
      throw RelifeException(
        code: 'NO_VERIFICATION_REQUEST',
        message: 'No active verification code found. Please request a new code.',
      );
    }
    if (latest.verifiedAt != null) {
      return SecurityHelper.toPublicUserDto(user, includePrivateContact: true);
    }
    if (latest.expiresAt.isBefore(DateTime.now().toUtc())) {
      throw RelifeException(
        code: 'CODE_EXPIRED',
        message: 'Verification code expired. Please request a new code.',
      );
    }
    if (latest.attempts >= 5) {
      throw RelifeException(
        code: 'TOO_MANY_ATTEMPTS',
        message: 'Too many invalid attempts. Request a new code.',
      );
    }

    final submittedHash = SecurityHelper.hashSecret(code.trim());
    if (!SecurityHelper.constantTimeEquals(submittedHash, latest.codeHash)) {
      await UserVerification.db.updateRow(
        session,
        latest.copyWith(attempts: latest.attempts + 1),
      );
      throw RelifeException(
        code: 'INVALID_CODE',
        message: 'Incorrect verification code.',
      );
    }

    final now = DateTime.now().toUtc();
    await UserVerification.db.updateRow(
      session,
      latest.copyWith(verifiedAt: now),
    );
    final updatedUser = await RelifeUser.db.updateRow(
      session,
      user.copyWith(isContactVerified: true),
    );
    return SecurityHelper.toPublicUserDto(
      updatedUser,
      includePrivateContact: true,
    );
  }

  Future<PublicUserDto> updateProfile(
    Session session, {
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
  }) async {
    final user = await SecurityHelper.requireUser(session, token);
    if (name.trim().length < 2) {
      throw RelifeException(
        code: 'INVALID_NAME',
        message: 'Name must be at least 2 characters.',
      );
    }

    final validInterests = interestsCsv
        .split(',')
        .map((e) => e.trim())
        .where(ElectronicsCatalog.validCategoryKeys.contains)
        .toSet()
        .join(',');

    final updated = await RelifeUser.db.updateRow(
      session,
      user.copyWith(
        name: name.trim(),
        bio: bio.trim(),
        organization: organization.trim(),
        accountIntent:
            const {'both', 'provider', 'seeker'}.contains(accountIntent)
                ? accountIntent
                : user.accountIntent,
        locality: locality.trim().isEmpty ? user.locality : locality.trim(),
        city: city.trim().isEmpty ? user.city : city.trim(),
        latitude: latitude,
        longitude: longitude,
        interestsCsv: validInterests,
        phone: (phone == null || phone.trim().isEmpty) ? null : phone.trim(),
      ),
    );
    return SecurityHelper.toPublicUserDto(updated, includePrivateContact: true);
  }
}
