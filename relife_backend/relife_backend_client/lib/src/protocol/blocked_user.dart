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

abstract class BlockedUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BlockedUser._({
    this.id,
    required this.blockerId,
    required this.blockedUserId,
    required this.createdAt,
  });

  factory BlockedUser({
    int? id,
    required int blockerId,
    required int blockedUserId,
    required DateTime createdAt,
  }) = _BlockedUserImpl;

  factory BlockedUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return BlockedUser(
      id: jsonSerialization['id'] as int?,
      blockerId: jsonSerialization['blockerId'] as int,
      blockedUserId: jsonSerialization['blockedUserId'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int blockerId;

  int blockedUserId;

  DateTime createdAt;

  /// Returns a shallow copy of this [BlockedUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BlockedUser copyWith({
    int? id,
    int? blockerId,
    int? blockedUserId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BlockedUser',
      if (id != null) 'id': id,
      'blockerId': blockerId,
      'blockedUserId': blockedUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BlockedUser',
      if (id != null) 'id': id,
      'blockerId': blockerId,
      'blockedUserId': blockedUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BlockedUserImpl extends BlockedUser {
  _BlockedUserImpl({
    int? id,
    required int blockerId,
    required int blockedUserId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         blockerId: blockerId,
         blockedUserId: blockedUserId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [BlockedUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BlockedUser copyWith({
    Object? id = _Undefined,
    int? blockerId,
    int? blockedUserId,
    DateTime? createdAt,
  }) {
    return BlockedUser(
      id: id is int? ? id : this.id,
      blockerId: blockerId ?? this.blockerId,
      blockedUserId: blockedUserId ?? this.blockedUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
