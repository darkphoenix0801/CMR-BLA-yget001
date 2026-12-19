import '../generated/protocol.dart';

/// Simple sliding-window in-memory rate limiter for Serverpod endpoints.
class RateLimiter {
  RateLimiter._();

  static final Map<String, List<DateTime>> _hits = {};

  /// Checks whether [actorKey] is allowed under [bucket].
  /// Throws [AppApiException] with [ApiErrorCode.rateLimited] if exceeded.
  static void check({
    required String bucket,
    required String actorKey,
    required int maxRequests,
    required Duration window,
  }) {
    final key = '$bucket::$actorKey';
    final now = DateTime.now().toUtc();
    final cutoff = now.subtract(window);
    final list = _hits.putIfAbsent(key, () => []);
    list.removeWhere((t) => t.isBefore(cutoff));
    if (list.length >= maxRequests) {
      throw AppApiException(
        code: ApiErrorCode.rateLimited,
        message: 'Too many requests. Please pause briefly and try again.',
      );
    }
    list.add(now);
  }

  /// Clears stored windows (useful in isolated tests).
  static void reset() => _hits.clear();
}
