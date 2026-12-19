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
import 'package:relife_backend_server/src/generated/protocol.dart' as _ix09anr2;
import 'package:serverpod/serverpod.dart' as _is;
import 'public_user_dto.dart' as _i1ofubxa;

abstract class AuthResponseDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  AuthResponseDto._({
    required this.token,
    required this.user,
    this.verificationHint,
  });

  factory AuthResponseDto({
    required String token,
    required _i1ofubxa.PublicUserDto user,
    String? verificationHint,
  }) = _AuthResponseDtoImpl;

  factory AuthResponseDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthResponseDto(
      token: jsonSerialization['token'] as String,
      user: _ix09anr2.Protocol().deserialize<_i1ofubxa.PublicUserDto>(
        jsonSerialization['user'],
      ),
      verificationHint: jsonSerialization['verificationHint'] as String?,
    );
  }

  String token;

  _i1ofubxa.PublicUserDto user;

  String? verificationHint;

  /// Returns a shallow copy of this [AuthResponseDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AuthResponseDto copyWith({
    String? token,
    _i1ofubxa.PublicUserDto? user,
    String? verificationHint,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthResponseDto',
      'token': token,
      'user': user.toJson(),
      if (verificationHint != null) 'verificationHint': verificationHint,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthResponseDto',
      'token': token,
      'user': user.toJsonForProtocol(),
      if (verificationHint != null) 'verificationHint': verificationHint,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuthResponseDtoImpl extends AuthResponseDto {
  _AuthResponseDtoImpl({
    required String token,
    required _i1ofubxa.PublicUserDto user,
    String? verificationHint,
  }) : super._(
         token: token,
         user: user,
         verificationHint: verificationHint,
       );

  /// Returns a shallow copy of this [AuthResponseDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AuthResponseDto copyWith({
    String? token,
    _i1ofubxa.PublicUserDto? user,
    Object? verificationHint = _Undefined,
  }) {
    return AuthResponseDto(
      token: token ?? this.token,
      user: user ?? this.user.copyWith(),
      verificationHint: verificationHint is String?
          ? verificationHint
          : this.verificationHint,
    );
  }
}
