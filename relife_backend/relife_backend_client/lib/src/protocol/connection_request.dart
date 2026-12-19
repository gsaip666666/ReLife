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

abstract class ConnectionRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConnectionRequest._({
    this.id,
    required this.listingId,
    required this.providerId,
    required this.requesterId,
    required this.status,
    required this.pickupWindow,
    required this.initialMessage,
    required this.providerConfirmedComplete,
    required this.requesterConfirmedComplete,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ConnectionRequest({
    int? id,
    required int listingId,
    required int providerId,
    required int requesterId,
    required String status,
    required String pickupWindow,
    required String initialMessage,
    required bool providerConfirmedComplete,
    required bool requesterConfirmedComplete,
    DateTime? completedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ConnectionRequestImpl;

  factory ConnectionRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConnectionRequest(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      providerId: jsonSerialization['providerId'] as int,
      requesterId: jsonSerialization['requesterId'] as int,
      status: jsonSerialization['status'] as String,
      pickupWindow: jsonSerialization['pickupWindow'] as String,
      initialMessage: jsonSerialization['initialMessage'] as String,
      providerConfirmedComplete: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['providerConfirmedComplete'],
      ),
      requesterConfirmedComplete: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['requesterConfirmedComplete'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int listingId;

  int providerId;

  int requesterId;

  String status;

  String pickupWindow;

  String initialMessage;

  bool providerConfirmedComplete;

  bool requesterConfirmedComplete;

  DateTime? completedAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ConnectionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConnectionRequest copyWith({
    int? id,
    int? listingId,
    int? providerId,
    int? requesterId,
    String? status,
    String? pickupWindow,
    String? initialMessage,
    bool? providerConfirmedComplete,
    bool? requesterConfirmedComplete,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConnectionRequest',
      if (id != null) 'id': id,
      'listingId': listingId,
      'providerId': providerId,
      'requesterId': requesterId,
      'status': status,
      'pickupWindow': pickupWindow,
      'initialMessage': initialMessage,
      'providerConfirmedComplete': providerConfirmedComplete,
      'requesterConfirmedComplete': requesterConfirmedComplete,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConnectionRequest',
      if (id != null) 'id': id,
      'listingId': listingId,
      'providerId': providerId,
      'requesterId': requesterId,
      'status': status,
      'pickupWindow': pickupWindow,
      'initialMessage': initialMessage,
      'providerConfirmedComplete': providerConfirmedComplete,
      'requesterConfirmedComplete': requesterConfirmedComplete,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConnectionRequestImpl extends ConnectionRequest {
  _ConnectionRequestImpl({
    int? id,
    required int listingId,
    required int providerId,
    required int requesterId,
    required String status,
    required String pickupWindow,
    required String initialMessage,
    required bool providerConfirmedComplete,
    required bool requesterConfirmedComplete,
    DateTime? completedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         listingId: listingId,
         providerId: providerId,
         requesterId: requesterId,
         status: status,
         pickupWindow: pickupWindow,
         initialMessage: initialMessage,
         providerConfirmedComplete: providerConfirmedComplete,
         requesterConfirmedComplete: requesterConfirmedComplete,
         completedAt: completedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ConnectionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConnectionRequest copyWith({
    Object? id = _Undefined,
    int? listingId,
    int? providerId,
    int? requesterId,
    String? status,
    String? pickupWindow,
    String? initialMessage,
    bool? providerConfirmedComplete,
    bool? requesterConfirmedComplete,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ConnectionRequest(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      providerId: providerId ?? this.providerId,
      requesterId: requesterId ?? this.requesterId,
      status: status ?? this.status,
      pickupWindow: pickupWindow ?? this.pickupWindow,
      initialMessage: initialMessage ?? this.initialMessage,
      providerConfirmedComplete:
          providerConfirmedComplete ?? this.providerConfirmedComplete,
      requesterConfirmedComplete:
          requesterConfirmedComplete ?? this.requesterConfirmedComplete,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
