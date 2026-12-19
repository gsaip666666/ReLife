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

abstract class ComponentListing
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ComponentListing._({
    this.id,
    required this.ownerId,
    required this.listingType,
    required this.status,
    required this.title,
    required this.description,
    required this.categoryKey,
    required this.condition,
    required this.quantity,
    required this.unit,
    required this.pricingType,
    required this.priceInr,
    required this.locality,
    required this.city,
    required this.latitude,
    required this.longitude,
    required this.pickupNotes,
    required this.tagsCsv,
    this.primaryPhotoPath,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ComponentListing({
    int? id,
    required int ownerId,
    required String listingType,
    required String status,
    required String title,
    required String description,
    required String categoryKey,
    required String condition,
    required int quantity,
    required String unit,
    required String pricingType,
    required int priceInr,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String pickupNotes,
    required String tagsCsv,
    String? primaryPhotoPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ComponentListingImpl;

  factory ComponentListing.fromJson(Map<String, dynamic> jsonSerialization) {
    return ComponentListing(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as int,
      listingType: jsonSerialization['listingType'] as String,
      status: jsonSerialization['status'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      categoryKey: jsonSerialization['categoryKey'] as String,
      condition: jsonSerialization['condition'] as String,
      quantity: jsonSerialization['quantity'] as int,
      unit: jsonSerialization['unit'] as String,
      pricingType: jsonSerialization['pricingType'] as String,
      priceInr: jsonSerialization['priceInr'] as int,
      locality: jsonSerialization['locality'] as String,
      city: jsonSerialization['city'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      pickupNotes: jsonSerialization['pickupNotes'] as String,
      tagsCsv: jsonSerialization['tagsCsv'] as String,
      primaryPhotoPath: jsonSerialization['primaryPhotoPath'] as String?,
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

  int ownerId;

  String listingType;

  String status;

  String title;

  String description;

  String categoryKey;

  String condition;

  int quantity;

  String unit;

  String pricingType;

  int priceInr;

  String locality;

  String city;

  double latitude;

  double longitude;

  String pickupNotes;

  String tagsCsv;

  String? primaryPhotoPath;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ComponentListing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ComponentListing copyWith({
    int? id,
    int? ownerId,
    String? listingType,
    String? status,
    String? title,
    String? description,
    String? categoryKey,
    String? condition,
    int? quantity,
    String? unit,
    String? pricingType,
    int? priceInr,
    String? locality,
    String? city,
    double? latitude,
    double? longitude,
    String? pickupNotes,
    String? tagsCsv,
    String? primaryPhotoPath,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComponentListing',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'listingType': listingType,
      'status': status,
      'title': title,
      'description': description,
      'categoryKey': categoryKey,
      'condition': condition,
      'quantity': quantity,
      'unit': unit,
      'pricingType': pricingType,
      'priceInr': priceInr,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'pickupNotes': pickupNotes,
      'tagsCsv': tagsCsv,
      if (primaryPhotoPath != null) 'primaryPhotoPath': primaryPhotoPath,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ComponentListing',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'listingType': listingType,
      'status': status,
      'title': title,
      'description': description,
      'categoryKey': categoryKey,
      'condition': condition,
      'quantity': quantity,
      'unit': unit,
      'pricingType': pricingType,
      'priceInr': priceInr,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'pickupNotes': pickupNotes,
      'tagsCsv': tagsCsv,
      if (primaryPhotoPath != null) 'primaryPhotoPath': primaryPhotoPath,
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

class _ComponentListingImpl extends ComponentListing {
  _ComponentListingImpl({
    int? id,
    required int ownerId,
    required String listingType,
    required String status,
    required String title,
    required String description,
    required String categoryKey,
    required String condition,
    required int quantity,
    required String unit,
    required String pricingType,
    required int priceInr,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String pickupNotes,
    required String tagsCsv,
    String? primaryPhotoPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         listingType: listingType,
         status: status,
         title: title,
         description: description,
         categoryKey: categoryKey,
         condition: condition,
         quantity: quantity,
         unit: unit,
         pricingType: pricingType,
         priceInr: priceInr,
         locality: locality,
         city: city,
         latitude: latitude,
         longitude: longitude,
         pickupNotes: pickupNotes,
         tagsCsv: tagsCsv,
         primaryPhotoPath: primaryPhotoPath,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ComponentListing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ComponentListing copyWith({
    Object? id = _Undefined,
    int? ownerId,
    String? listingType,
    String? status,
    String? title,
    String? description,
    String? categoryKey,
    String? condition,
    int? quantity,
    String? unit,
    String? pricingType,
    int? priceInr,
    String? locality,
    String? city,
    double? latitude,
    double? longitude,
    String? pickupNotes,
    String? tagsCsv,
    Object? primaryPhotoPath = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ComponentListing(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      listingType: listingType ?? this.listingType,
      status: status ?? this.status,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryKey: categoryKey ?? this.categoryKey,
      condition: condition ?? this.condition,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      pricingType: pricingType ?? this.pricingType,
      priceInr: priceInr ?? this.priceInr,
      locality: locality ?? this.locality,
      city: city ?? this.city,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      pickupNotes: pickupNotes ?? this.pickupNotes,
      tagsCsv: tagsCsv ?? this.tagsCsv,
      primaryPhotoPath: primaryPhotoPath is String?
          ? primaryPhotoPath
          : this.primaryPhotoPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
