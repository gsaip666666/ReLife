/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class PublicUserDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PublicUserDto._({
    required this.id,
    required this.name,
    required this.organization,
    required this.bio,
    required this.role,
    required this.accountIntent,
    required this.locality,
    required this.city,
    required this.latitude,
    required this.longitude,
    required this.interestsCsv,
    required this.isContactVerified,
    required this.isIdentityVerified,
    required this.averageRating,
    required this.reviewCount,
    required this.completedExchanges,
    required this.createdAt,
    this.authorizedEmail,
    this.authorizedPhone,
  });

  factory PublicUserDto({
    required int id,
    required String name,
    required String organization,
    required String bio,
    required String role,
    required String accountIntent,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String interestsCsv,
    required bool isContactVerified,
    required bool isIdentityVerified,
    required double averageRating,
    required int reviewCount,
    required int completedExchanges,
    required DateTime createdAt,
    String? authorizedEmail,
    String? authorizedPhone,
  }) = _PublicUserDtoImpl;

  factory PublicUserDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return PublicUserDto(
      id: jsonSerialization['id'] as int,
      name: jsonSerialization['name'] as String,
      organization: jsonSerialization['organization'] as String,
      bio: jsonSerialization['bio'] as String,
      role: jsonSerialization['role'] as String,
      accountIntent: jsonSerialization['accountIntent'] as String,
      locality: jsonSerialization['locality'] as String,
      city: jsonSerialization['city'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      interestsCsv: jsonSerialization['interestsCsv'] as String,
      isContactVerified: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isContactVerified'],
      ),
      isIdentityVerified: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isIdentityVerified'],
      ),
      averageRating: (jsonSerialization['averageRating'] as num).toDouble(),
      reviewCount: jsonSerialization['reviewCount'] as int,
      completedExchanges: jsonSerialization['completedExchanges'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      authorizedEmail: jsonSerialization['authorizedEmail'] as String?,
      authorizedPhone: jsonSerialization['authorizedPhone'] as String?,
    );
  }

  int id;

  String name;

  String organization;

  String bio;

  String role;

  String accountIntent;

  String locality;

  String city;

  double latitude;

  double longitude;

  String interestsCsv;

  bool isContactVerified;

  bool isIdentityVerified;

  double averageRating;

  int reviewCount;

  int completedExchanges;

  DateTime createdAt;

  String? authorizedEmail;

  String? authorizedPhone;

  /// Returns a shallow copy of this [PublicUserDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PublicUserDto copyWith({
    int? id,
    String? name,
    String? organization,
    String? bio,
    String? role,
    String? accountIntent,
    String? locality,
    String? city,
    double? latitude,
    double? longitude,
    String? interestsCsv,
    bool? isContactVerified,
    bool? isIdentityVerified,
    double? averageRating,
    int? reviewCount,
    int? completedExchanges,
    DateTime? createdAt,
    String? authorizedEmail,
    String? authorizedPhone,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PublicUserDto',
      'id': id,
      'name': name,
      'organization': organization,
      'bio': bio,
      'role': role,
      'accountIntent': accountIntent,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'interestsCsv': interestsCsv,
      'isContactVerified': isContactVerified,
      'isIdentityVerified': isIdentityVerified,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'completedExchanges': completedExchanges,
      'createdAt': createdAt.toJson(),
      if (authorizedEmail != null) 'authorizedEmail': authorizedEmail,
      if (authorizedPhone != null) 'authorizedPhone': authorizedPhone,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PublicUserDto',
      'id': id,
      'name': name,
      'organization': organization,
      'bio': bio,
      'role': role,
      'accountIntent': accountIntent,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'interestsCsv': interestsCsv,
      'isContactVerified': isContactVerified,
      'isIdentityVerified': isIdentityVerified,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'completedExchanges': completedExchanges,
      'createdAt': createdAt.toJson(),
      if (authorizedEmail != null) 'authorizedEmail': authorizedEmail,
      if (authorizedPhone != null) 'authorizedPhone': authorizedPhone,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PublicUserDtoImpl extends PublicUserDto {
  _PublicUserDtoImpl({
    required int id,
    required String name,
    required String organization,
    required String bio,
    required String role,
    required String accountIntent,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String interestsCsv,
    required bool isContactVerified,
    required bool isIdentityVerified,
    required double averageRating,
    required int reviewCount,
    required int completedExchanges,
    required DateTime createdAt,
    String? authorizedEmail,
    String? authorizedPhone,
  }) : super._(
         id: id,
         name: name,
         organization: organization,
         bio: bio,
         role: role,
         accountIntent: accountIntent,
         locality: locality,
         city: city,
         latitude: latitude,
         longitude: longitude,
         interestsCsv: interestsCsv,
         isContactVerified: isContactVerified,
         isIdentityVerified: isIdentityVerified,
         averageRating: averageRating,
         reviewCount: reviewCount,
         completedExchanges: completedExchanges,
         createdAt: createdAt,
         authorizedEmail: authorizedEmail,
         authorizedPhone: authorizedPhone,
       );

  /// Returns a shallow copy of this [PublicUserDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PublicUserDto copyWith({
    int? id,
    String? name,
    String? organization,
    String? bio,
    String? role,
    String? accountIntent,
    String? locality,
    String? city,
    double? latitude,
    double? longitude,
    String? interestsCsv,
    bool? isContactVerified,
    bool? isIdentityVerified,
    double? averageRating,
    int? reviewCount,
    int? completedExchanges,
    DateTime? createdAt,
    Object? authorizedEmail = _Undefined,
    Object? authorizedPhone = _Undefined,
  }) {
    return PublicUserDto(
      id: id ?? this.id,
      name: name ?? this.name,
      organization: organization ?? this.organization,
      bio: bio ?? this.bio,
      role: role ?? this.role,
      accountIntent: accountIntent ?? this.accountIntent,
      locality: locality ?? this.locality,
      city: city ?? this.city,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      interestsCsv: interestsCsv ?? this.interestsCsv,
      isContactVerified: isContactVerified ?? this.isContactVerified,
      isIdentityVerified: isIdentityVerified ?? this.isIdentityVerified,
      averageRating: averageRating ?? this.averageRating,
      reviewCount: reviewCount ?? this.reviewCount,
      completedExchanges: completedExchanges ?? this.completedExchanges,
      createdAt: createdAt ?? this.createdAt,
      authorizedEmail: authorizedEmail is String?
          ? authorizedEmail
          : this.authorizedEmail,
      authorizedPhone: authorizedPhone is String?
          ? authorizedPhone
          : this.authorizedPhone,
    );
  }
}
