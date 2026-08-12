import 'package:shared_preferences/shared_preferences.dart';

import '../constants/api_constants.dart';

/// Policy for local Pokédex cache freshness.
abstract final class CachePolicy {
  /// Re-download remote data when the last sync is older than this.
  static const Duration refreshInterval = Duration(days: 30);

  static DateTime? lastSyncAt(SharedPreferences prefs) {
    final raw = prefs.getString(StorageKeys.lastDataSync);
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw);
  }

  static Future<void> markSynced(SharedPreferences prefs, [DateTime? at]) {
    return prefs.setString(
      StorageKeys.lastDataSync,
      (at ?? DateTime.now()).toIso8601String(),
    );
  }

  static Future<void> clearSyncMarker(SharedPreferences prefs) {
    return prefs.remove(StorageKeys.lastDataSync);
  }

  /// True when a successful sync exists and is still within [refreshInterval].
  static bool isFresh(SharedPreferences prefs, {DateTime? now}) {
    final last = lastSyncAt(prefs);
    if (last == null) return false;
    final current = now ?? DateTime.now();
    return current.difference(last) < refreshInterval;
  }

  /// True when we have never synced, or the sync is older than 30 days.
  static bool needsSync(SharedPreferences prefs, {DateTime? now}) =>
      !isFresh(prefs, now: now);

  static Duration? timeUntilRefresh(SharedPreferences prefs, {DateTime? now}) {
    final last = lastSyncAt(prefs);
    if (last == null) return Duration.zero;
    final current = now ?? DateTime.now();
    final remaining = refreshInterval - current.difference(last);
    return remaining.isNegative ? Duration.zero : remaining;
  }
}
