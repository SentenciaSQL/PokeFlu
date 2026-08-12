import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/cache/cache_policy.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/helpers.dart';
import '../datasources/pokemon_local_datasource.dart';
import '../datasources/pokemon_remote_datasource.dart';

/// Downloads and caches Pokédex data on first launch and every 30 days.
class PokemonPrefetchService {
  PokemonPrefetchService({
    required PokemonRemoteDataSource remote,
    required PokemonLocalDataSource local,
    required SharedPreferences prefs,
    Connectivity? connectivity,
  })  : _remote = remote,
        _local = local,
        _prefs = prefs,
        _connectivity = connectivity ?? Connectivity();

  final PokemonRemoteDataSource _remote;
  final PokemonLocalDataSource _local;
  final SharedPreferences _prefs;
  final Connectivity _connectivity;

  static const int pageSize = ApiConstants.defaultPageSize;

  bool get needsSync => CachePolicy.needsSync(_prefs);

  bool get hasFreshCache => CachePolicy.isFresh(_prefs);

  DateTime? get lastSyncAt => CachePolicy.lastSyncAt(_prefs);

  /// Whether local list/details cache already has usable data.
  Future<bool> get hasCachedData async {
    final firstPage = await _local.getCachedPokemonList('list_0_$pageSize');
    return firstPage != null && firstPage.results.isNotEmpty;
  }

  Future<bool> get _isOnline async {
    final results = await _connectivity.checkConnectivity();
    return results.isNotEmpty &&
        !results.every((r) => r == ConnectivityResult.none);
  }

  /// Prefetches Pokémon list pages + details into Hive.
  ///
  /// Calls [onProgress] with `(downloaded, total)`.
  /// Skips work when cache is fresh unless [force] is true.
  Future<PrefetchResult> sync({
    void Function(int downloaded, int total)? onProgress,
    bool force = false,
  }) async {
    if (!force && !needsSync) {
      return PrefetchResult.skipped(lastSyncAt: lastSyncAt);
    }

    if (!await _isOnline) {
      final hasCache = await hasCachedData;
      if (hasCache) {
        return PrefetchResult.offlineWithCache(lastSyncAt: lastSyncAt);
      }
      throw const NetworkException(
        'Unable to download Pokédex data. Check your internet connection.',
      );
    }

    final meta = await _remote.getPokemonList(offset: 0, limit: 1);
    await _local.cachePokemonList('count_meta', meta);
    final total = meta.count;
    var downloaded = 0;
    onProgress?.call(downloaded, total);

    var offset = 0;
    while (offset < total) {
      final page = await _remote.getPokemonList(
        offset: offset,
        limit: pageSize,
      );
      await _local.cachePokemonList('list_${offset}_$pageSize', page);

      await Future.wait(
        page.results.map((item) async {
          final id = extractIdFromUrl(item.url);
          final key = id?.toString() ?? item.name;
          final model = await _remote.getPokemonDetails(key);
          await _local.cachePokemonDetails(model);
        }),
      );

      downloaded = (offset + page.results.length).clamp(0, total);
      offset += pageSize;
      onProgress?.call(downloaded, total);

      if (page.next == null) break;
    }

    await CachePolicy.markSynced(_prefs);
    return PrefetchResult.completed(
      downloaded: downloaded,
      total: total,
      lastSyncAt: CachePolicy.lastSyncAt(_prefs),
    );
  }
}

class PrefetchResult {
  const PrefetchResult._({
    required this.status,
    this.downloaded = 0,
    this.total = 0,
    this.lastSyncAt,
  });

  factory PrefetchResult.skipped({DateTime? lastSyncAt}) => PrefetchResult._(
        status: PrefetchStatus.skipped,
        lastSyncAt: lastSyncAt,
      );

  factory PrefetchResult.offlineWithCache({DateTime? lastSyncAt}) =>
      PrefetchResult._(
        status: PrefetchStatus.offlineWithCache,
        lastSyncAt: lastSyncAt,
      );

  factory PrefetchResult.completed({
    required int downloaded,
    required int total,
    DateTime? lastSyncAt,
  }) =>
      PrefetchResult._(
        status: PrefetchStatus.completed,
        downloaded: downloaded,
        total: total,
        lastSyncAt: lastSyncAt,
      );

  final PrefetchStatus status;
  final int downloaded;
  final int total;
  final DateTime? lastSyncAt;
}

enum PrefetchStatus {
  skipped,
  offlineWithCache,
  completed,
}
