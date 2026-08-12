import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pokedex_flutter/core/cache/cache_policy.dart';
import 'package:pokedex_flutter/core/constants/api_constants.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CachePolicy', () {
    test('needs sync when never downloaded', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      expect(CachePolicy.needsSync(prefs), isTrue);
      expect(CachePolicy.isFresh(prefs), isFalse);
    });

    test('is fresh within 30 days', () async {
      final now = DateTime(2026, 8, 11);
      SharedPreferences.setMockInitialValues({
        StorageKeys.lastDataSync: now.subtract(const Duration(days: 10)).toIso8601String(),
      });
      final prefs = await SharedPreferences.getInstance();
      expect(CachePolicy.isFresh(prefs, now: now), isTrue);
      expect(CachePolicy.needsSync(prefs, now: now), isFalse);
    });

    test('needs sync after 30 days', () async {
      final now = DateTime(2026, 8, 11);
      SharedPreferences.setMockInitialValues({
        StorageKeys.lastDataSync:
            now.subtract(const Duration(days: 31)).toIso8601String(),
      });
      final prefs = await SharedPreferences.getInstance();
      expect(CachePolicy.isFresh(prefs, now: now), isFalse);
      expect(CachePolicy.needsSync(prefs, now: now), isTrue);
    });

    test('markSynced persists timestamp', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final stamped = DateTime(2026, 1, 1, 12);
      await CachePolicy.markSynced(prefs, stamped);
      expect(CachePolicy.lastSyncAt(prefs), stamped);
    });
  });
}
