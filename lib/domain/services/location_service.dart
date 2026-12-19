import '../models/geo_location.dart';

class LocationResolution {
  const LocationResolution({
    required this.location,
    required this.sourceNote,
  });

  final GeoLocation location;
  final String sourceNote;
}

/// Contract for resolving the user's current geographic coordinates and
/// offering preset localities when GPS is unavailable (e.g. desktop/emulator).
abstract class LocationService {
  Future<LocationResolution> resolveCurrentLocation();

  List<GeoLocation> getPresetLocations();
}
