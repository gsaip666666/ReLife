class GeoLocation {
  const GeoLocation({
    required this.latitude,
    required this.longitude,
    required this.locality,
    required this.city,
    this.isLiveGps = false,
  });

  final double latitude;
  final double longitude;
  final String locality;
  final String city;
  final bool isLiveGps;

  String get displayLabel => '$locality, $city';

  GeoLocation copyWith({
    double? latitude,
    double? longitude,
    String? locality,
    String? city,
    bool? isLiveGps,
  }) {
    return GeoLocation(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locality: locality ?? this.locality,
      city: city ?? this.city,
      isLiveGps: isLiveGps ?? this.isLiveGps,
    );
  }

  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
        'locality': locality,
        'city': city,
        'isLiveGps': isLiveGps,
      };

  factory GeoLocation.fromJson(Map<String, dynamic> json) {
    return GeoLocation(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      locality: json['locality'] as String? ?? 'Unknown Area',
      city: json['city'] as String? ?? 'Unknown City',
      isLiveGps: json['isLiveGps'] as bool? ?? false,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GeoLocation &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.locality == locality &&
        other.city == city &&
        other.isLiveGps == isLiveGps;
  }

  @override
  int get hashCode =>
      Object.hash(latitude, longitude, locality, city, isLiveGps);
}
