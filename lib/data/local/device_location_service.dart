import 'package:geolocator/geolocator.dart';

import '../../domain/models/geo_location.dart';
import '../../domain/services/location_service.dart';

class DeviceLocationService implements LocationService {
  static const GeoLocation defaultHub = GeoLocation(
    latitude: 12.9716,
    longitude: 77.6412,
    locality: 'Indiranagar',
    city: 'Bengaluru',
  );

  static const List<GeoLocation> presets = [
    defaultHub,
    GeoLocation(
      latitude: 12.9352,
      longitude: 77.6245,
      locality: 'Koramangala',
      city: 'Bengaluru',
    ),
    GeoLocation(
      latitude: 12.9121,
      longitude: 77.6446,
      locality: 'HSR Layout',
      city: 'Bengaluru',
    ),
    GeoLocation(
      latitude: 12.9784,
      longitude: 77.5913,
      locality: 'MG Road',
      city: 'Bengaluru',
    ),
    GeoLocation(
      latitude: 12.9698,
      longitude: 77.7499,
      locality: 'Whitefield',
      city: 'Bengaluru',
    ),
  ];

  @override
  List<GeoLocation> getPresetLocations() => presets;

  @override
  Future<LocationResolution> resolveCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const LocationResolution(
          location: defaultHub,
          sourceNote:
              'Location services disabled — select a manual neighborhood or enable GPS.',
        );
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return const LocationResolution(
          location: defaultHub,
          sourceNote:
              'Location permission denied — using manual locality selection.',
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 6),
        ),
      );

      return LocationResolution(
        location: GeoLocation(
          latitude: position.latitude,
          longitude: position.longitude,
          locality: 'Live GPS Area',
          city:
              '${position.latitude.toStringAsFixed(3)}, ${position.longitude.toStringAsFixed(3)}',
          isLiveGps: true,
        ),
        sourceNote: 'Live device GPS location active.',
      );
    } catch (_) {
      return const LocationResolution(
        location: defaultHub,
        sourceNote: 'GPS unavailable — using manual location selection.',
      );
    }
  }
}
