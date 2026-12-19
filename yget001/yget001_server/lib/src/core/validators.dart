import '../generated/protocol.dart';
import 'geo_utils.dart';

/// Strict input validation helpers used by endpoints before delegating to services.
class Validators {
  Validators._();

  static String requireNonEmpty(
    String value, {
    required String field,
    int minLength = 1,
    int maxLength = 500,
  }) {
    final trimmed = value.trim();
    if (trimmed.length < minLength) {
      throw AppApiException(
        code: ApiErrorCode.validationError,
        field: field,
        message: '$field must be at least $minLength characters.',
      );
    }
    if (trimmed.length > maxLength) {
      throw AppApiException(
        code: ApiErrorCode.validationError,
        field: field,
        message: '$field must be at most $maxLength characters.',
      );
    }
    return trimmed;
  }

  static String? optionalTrimmed(
    String? value, {
    required String field,
    int maxLength = 1000,
  }) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > maxLength) {
      throw AppApiException(
        code: ApiErrorCode.validationError,
        field: field,
        message: '$field must be at most $maxLength characters.',
      );
    }
    return trimmed;
  }

  static String? optionalSafeUrl(String? url, {required String field}) {
    final trimmed = optionalTrimmed(url, field: field, maxLength: 1000);
    if (trimmed == null) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
      throw AppApiException(
        code: ApiErrorCode.validationError,
        field: field,
        message: '$field must be a valid http or https URL.',
      );
    }
    return trimmed;
  }

  static void requireCoordinates(double lat, double lng) {
    if (!GeoUtils.isValidCoordinate(lat, lng)) {
      throw AppApiException(
        code: ApiErrorCode.validationError,
        field: 'coordinates',
        message: 'Coordinates must be valid WGS84 latitude/longitude values.',
      );
    }
  }

  static int clampLimit(int? limit, {int fallback = 20, int max = 50}) {
    if (limit == null || limit <= 0) return fallback;
    return limit > max ? max : limit;
  }

  static int clampOffset(int? offset) {
    if (offset == null || offset < 0) return 0;
    return offset;
  }

  /// Basic defense against abusive text or obvious script tags in user content.
  static String sanitizeUserText(String text) {
    return text
        .replaceAll(RegExp(r'<script[^>]*>.*?</script>', caseSensitive: false), '')
        .replaceAll(RegExp(r'<[^>]+>'), '')
        .trim();
  }
}
