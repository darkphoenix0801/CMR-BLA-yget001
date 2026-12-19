import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Deterministic emergency quick-dial & user-initiated live location share.
/// Zero background tracking.
class EmergencyActions {
  EmergencyActions._();

  static Future<bool> dialNumber(String number) async {
    final cleaned = number.replaceAll(RegExp(r'[^0-9+]'), '');
    if (cleaned.isEmpty) return false;
    final uri = Uri(scheme: 'tel', path: cleaned);
    if (await canLaunchUrl(uri)) {
      return launchUrl(uri);
    }
    return false;
  }

  static Future<bool> shareLocationViaSms({
    required double lat,
    required double lng,
    String? placeName,
  }) async {
    final mapLink = 'https://www.openstreetmap.org/?mlat=$lat&mlon=$lng#map=17/$lat/$lng';
    final text =
        'Footsteps of Time — I am sharing my current location${placeName != null ? ' near $placeName' : ''}: $mapLink (${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)})';
    final uri = Uri(
      scheme: 'sms',
      queryParameters: {'body': text},
    );
    if (await canLaunchUrl(uri)) {
      return launchUrl(uri);
    }
    return false;
  }

  static Future<bool> shareLocationViaWhatsApp({
    required double lat,
    required double lng,
    String? placeName,
  }) async {
    final mapLink = 'https://www.openstreetmap.org/?mlat=$lat&mlon=$lng#map=17/$lat/$lng';
    final text =
        'Footsteps of Time — Sharing my live location${placeName != null ? ' near $placeName' : ''}: $mapLink';
    final uri = Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}');
    if (await canLaunchUrl(uri)) {
      return launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    return false;
  }

  static Future<void> openExternalUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid source link.')),
      );
      return;
    }
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open $url')),
        );
      }
    }
  }
}
