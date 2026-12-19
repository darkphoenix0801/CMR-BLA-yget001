import 'package:yget001_client/yget001_client.dart';

/// Translates Serverpod exceptions and network errors into concise user-friendly copy.
String formatApiError(Object error) {
  if (error is AppApiException) {
    return error.message;
  }
  final raw = error.toString();
  if (raw.contains('SocketException') ||
      raw.contains('Failed host lookup') ||
      raw.contains('Connection refused')) {
    return 'Unable to reach Footsteps server. Check your connection or try offline cached view.';
  }
  if (raw.contains('TimeoutException')) {
    return 'Request timed out. Please retry.';
  }
  return raw.replaceFirst('Exception: ', '');
}
