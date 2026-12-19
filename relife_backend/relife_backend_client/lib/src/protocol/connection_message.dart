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

abstract class ConnectionMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConnectionMessage._({
    this.id,
    required this.connectionId,
    required this.senderId,
    required this.senderName,
    required this.body,
    required this.isSystem,
    required this.sentAt,
  });

  factory ConnectionMessage({
    int? id,
    required int connectionId,
    required int senderId,
    required String senderName,
    required String body,
    required bool isSystem,
    required DateTime sentAt,
  }) = _ConnectionMessageImpl;

  factory ConnectionMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConnectionMessage(
      id: jsonSerialization['id'] as int?,
      connectionId: jsonSerialization['connectionId'] as int,
      senderId: jsonSerialization['senderId'] as int,
      senderName: jsonSerialization['senderName'] as String,
      body: jsonSerialization['body'] as String,
      isSystem: _isc.BoolJsonExtension.fromJson(jsonSerialization['isSystem']),
      sentAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int connectionId;

  int senderId;

  String senderName;

  String body;

  bool isSystem;

  DateTime sentAt;

  /// Returns a shallow copy of this [ConnectionMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConnectionMessage copyWith({
    int? id,
    int? connectionId,
    int? senderId,
    String? senderName,
    String? body,
    bool? isSystem,
    DateTime? sentAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConnectionMessage',
      if (id != null) 'id': id,
      'connectionId': connectionId,
      'senderId': senderId,
      'senderName': senderName,
      'body': body,
      'isSystem': isSystem,
      'sentAt': sentAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConnectionMessage',
      if (id != null) 'id': id,
      'connectionId': connectionId,
      'senderId': senderId,
      'senderName': senderName,
      'body': body,
      'isSystem': isSystem,
      'sentAt': sentAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConnectionMessageImpl extends ConnectionMessage {
  _ConnectionMessageImpl({
    int? id,
    required int connectionId,
    required int senderId,
    required String senderName,
    required String body,
    required bool isSystem,
    required DateTime sentAt,
  }) : super._(
         id: id,
         connectionId: connectionId,
         senderId: senderId,
         senderName: senderName,
         body: body,
         isSystem: isSystem,
         sentAt: sentAt,
       );

  /// Returns a shallow copy of this [ConnectionMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConnectionMessage copyWith({
    Object? id = _Undefined,
    int? connectionId,
    int? senderId,
    String? senderName,
    String? body,
    bool? isSystem,
    DateTime? sentAt,
  }) {
    return ConnectionMessage(
      id: id is int? ? id : this.id,
      connectionId: connectionId ?? this.connectionId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      body: body ?? this.body,
      isSystem: isSystem ?? this.isSystem,
      sentAt: sentAt ?? this.sentAt,
    );
  }
}
