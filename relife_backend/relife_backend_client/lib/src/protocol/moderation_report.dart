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

abstract class ModerationReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationReport._({
    this.id,
    required this.reporterId,
    this.targetUserId,
    this.targetListingId,
    required this.reason,
    required this.details,
    required this.status,
    this.resolutionNote,
    this.resolvedByUserId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ModerationReport({
    int? id,
    required int reporterId,
    int? targetUserId,
    int? targetListingId,
    required String reason,
    required String details,
    required String status,
    String? resolutionNote,
    int? resolvedByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ModerationReportImpl;

  factory ModerationReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationReport(
      id: jsonSerialization['id'] as int?,
      reporterId: jsonSerialization['reporterId'] as int,
      targetUserId: jsonSerialization['targetUserId'] as int?,
      targetListingId: jsonSerialization['targetListingId'] as int?,
      reason: jsonSerialization['reason'] as String,
      details: jsonSerialization['details'] as String,
      status: jsonSerialization['status'] as String,
      resolutionNote: jsonSerialization['resolutionNote'] as String?,
      resolvedByUserId: jsonSerialization['resolvedByUserId'] as int?,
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

  int reporterId;

  int? targetUserId;

  int? targetListingId;

  String reason;

  String details;

  String status;

  String? resolutionNote;

  int? resolvedByUserId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ModerationReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationReport copyWith({
    int? id,
    int? reporterId,
    int? targetUserId,
    int? targetListingId,
    String? reason,
    String? details,
    String? status,
    String? resolutionNote,
    int? resolvedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationReport',
      if (id != null) 'id': id,
      'reporterId': reporterId,
      if (targetUserId != null) 'targetUserId': targetUserId,
      if (targetListingId != null) 'targetListingId': targetListingId,
      'reason': reason,
      'details': details,
      'status': status,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationReport',
      if (id != null) 'id': id,
      'reporterId': reporterId,
      if (targetUserId != null) 'targetUserId': targetUserId,
      if (targetListingId != null) 'targetListingId': targetListingId,
      'reason': reason,
      'details': details,
      'status': status,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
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

class _ModerationReportImpl extends ModerationReport {
  _ModerationReportImpl({
    int? id,
    required int reporterId,
    int? targetUserId,
    int? targetListingId,
    required String reason,
    required String details,
    required String status,
    String? resolutionNote,
    int? resolvedByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         reporterId: reporterId,
         targetUserId: targetUserId,
         targetListingId: targetListingId,
         reason: reason,
         details: details,
         status: status,
         resolutionNote: resolutionNote,
         resolvedByUserId: resolvedByUserId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ModerationReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationReport copyWith({
    Object? id = _Undefined,
    int? reporterId,
    Object? targetUserId = _Undefined,
    Object? targetListingId = _Undefined,
    String? reason,
    String? details,
    String? status,
    Object? resolutionNote = _Undefined,
    Object? resolvedByUserId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ModerationReport(
      id: id is int? ? id : this.id,
      reporterId: reporterId ?? this.reporterId,
      targetUserId: targetUserId is int? ? targetUserId : this.targetUserId,
      targetListingId: targetListingId is int?
          ? targetListingId
          : this.targetListingId,
      reason: reason ?? this.reason,
      details: details ?? this.details,
      status: status ?? this.status,
      resolutionNote: resolutionNote is String?
          ? resolutionNote
          : this.resolutionNote,
      resolvedByUserId: resolvedByUserId is int?
          ? resolvedByUserId
          : this.resolvedByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
