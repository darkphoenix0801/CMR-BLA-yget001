import 'dart:math' as math;

/// Geographic and distance utilities (Haversine formula in Dart).
class GeoUtils {
  GeoUtils._();

  static const double _earthRadiusMeters = 6371000.0;

  /// Calculates great-circle distance in meters between two WGS84 coordinates.
  static double haversineMeters(
    double lat1,
    double lng1,
    double lat2,
    double lng2,
  ) {
    final dLat = _toRadians(lat2 - lat1);
    final dLng = _toRadians(lng2 - lng1);
    final rLat1 = _toRadians(lat1);
    final rLat2 = _toRadians(lat2);

    final sinDLat = math.sin(dLat / 2);
    final sinDLng = math.sin(dLng / 2);
    final a =
        sinDLat * sinDLat +
        math.cos(rLat1) * math.cos(rLat2) * sinDLng * sinDLng;
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return _earthRadiusMeters * c;
  }

  static double _toRadians(double deg) => deg * (math.pi / 180.0);

  /// Estimates travel time in whole minutes for walking (~4.5 km/h) or driving (~24 km/h urban).
  static int estimateMinutes(double distanceMeters, {bool driving = false}) {
    final speedMps = driving ? 6.67 : 1.25;
    final mins = (distanceMeters / speedMps / 60.0).ceil();
    return math.max(1, mins);
  }

  static bool isValidCoordinate(double lat, double lng) {
    return lat.isFinite &&
        lng.isFinite &&
        lat >= -90.0 &&
        lat <= 90.0 &&
        lng >= -180.0 &&
        lng <= 180.0;
  }
}
