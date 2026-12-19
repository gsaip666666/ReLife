import 'package:flutter_test/flutter_test.dart';
import 'package:relife/core/utils/geo_utils.dart';
import 'package:relife/domain/models/geo_location.dart';

void main() {
  group('GeoUtils', () {
    test('returns zero distance for identical coordinates', () {
      const a = GeoLocation(
        latitude: 12.9716,
        longitude: 77.6412,
        locality: 'Indiranagar',
        city: 'Bengaluru',
      );
      expect(GeoUtils.distanceKm(a, a), closeTo(0.0, 0.0001));
    });

    test('computes realistic Haversine distance between nearby hubs', () {
      const indiranagar = GeoLocation(
        latitude: 12.9716,
        longitude: 77.6412,
        locality: 'Indiranagar',
        city: 'Bengaluru',
      );
      const koramangala = GeoLocation(
        latitude: 12.9352,
        longitude: 77.6245,
        locality: 'Koramangala',
        city: 'Bengaluru',
      );

      final km = GeoUtils.distanceKm(indiranagar, koramangala);
      expect(km, greaterThan(3.5));
      expect(km, lessThan(5.5));
    });

    test('formats sub-kilometer distances cleanly', () {
      expect(GeoUtils.formatDistance(0.15), '150 m away');
      expect(GeoUtils.formatDistance(2.34), '2.3 km');
      expect(GeoUtils.formatDistance(14.8), '15 km');
    });
  });
}
