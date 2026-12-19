import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/theme/app_tokens.dart';

class LocationSnapshot {
  const LocationSnapshot({
    required this.latitude,
    required this.longitude,
    this.accuracyMeters,
    this.heading,
    required this.isLiveGps,
    required this.statusMessage,
  });

  final double latitude;
  final double longitude;
  final double? accuracyMeters;
  final double? heading;
  final bool isLiveGps;
  final String statusMessage;

  static const fallbackCharminar = LocationSnapshot(
    latitude: AppConfig.defaultLat,
    longitude: AppConfig.defaultLng,
    isLiveGps: false,
    statusMessage: 'Using Charminar area fallback (GPS unavailable or denied).',
  );
}

/// Foreground-only location helper. No background tracking ever.
class DeviceLocationService {
  DeviceLocationService._();

  static Future<LocationSnapshot> resolveCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const LocationSnapshot(
          latitude: AppConfig.defaultLat,
          longitude: AppConfig.defaultLng,
          isLiveGps: false,
          statusMessage: 'Location services are turned off — showing Hyderabad center.',
        );
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return const LocationSnapshot(
          latitude: AppConfig.defaultLat,
          longitude: AppConfig.defaultLng,
          isLiveGps: false,
          statusMessage: 'Location permission denied — showing Hyderabad center.',
        );
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 8),
        ),
      );
      final lowAcc = pos.accuracy > 100;
      return LocationSnapshot(
        latitude: pos.latitude,
        longitude: pos.longitude,
        accuracyMeters: pos.accuracy,
        heading: pos.heading,
        isLiveGps: true,
        statusMessage: lowAcc
            ? 'Live GPS active (low accuracy: ±${pos.accuracy.round()} m).'
            : 'Live GPS active (±${pos.accuracy.round()} m).',
      );
    } catch (e) {
      debugPrint('Location resolve fallback: $e');
      return LocationSnapshot.fallbackCharminar;
    }
  }
}
