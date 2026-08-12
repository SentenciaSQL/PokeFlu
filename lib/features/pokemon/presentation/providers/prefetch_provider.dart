import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../data/services/pokemon_prefetch_service.dart';
import 'pokemon_list_provider.dart';

final pokemonPrefetchServiceProvider = Provider<PokemonPrefetchService>((ref) {
  final local = ref.watch(pokemonLocalDataSourceProvider).requireValue;
  return PokemonPrefetchService(
    remote: ref.watch(pokemonRemoteDataSourceProvider),
    local: local,
    prefs: ref.watch(sharedPreferencesProvider),
  );
});

enum PrefetchUiStatus {
  checking,
  downloading,
  ready,
  error,
}

class PrefetchUiState {
  const PrefetchUiState({
    this.status = PrefetchUiStatus.checking,
    this.downloaded = 0,
    this.total = 0,
    this.message,
    this.isBackgroundRefresh = false,
  });

  final PrefetchUiStatus status;
  final int downloaded;
  final int total;
  final String? message;
  final bool isBackgroundRefresh;

  double get progress {
    if (total <= 0) return 0;
    return (downloaded / total).clamp(0.0, 1.0);
  }

  PrefetchUiState copyWith({
    PrefetchUiStatus? status,
    int? downloaded,
    int? total,
    String? message,
    bool? isBackgroundRefresh,
    bool clearMessage = false,
  }) {
    return PrefetchUiState(
      status: status ?? this.status,
      downloaded: downloaded ?? this.downloaded,
      total: total ?? this.total,
      message: clearMessage ? null : message ?? this.message,
      isBackgroundRefresh: isBackgroundRefresh ?? this.isBackgroundRefresh,
    );
  }
}

class PrefetchNotifier extends StateNotifier<PrefetchUiState> {
  PrefetchNotifier(this._service) : super(const PrefetchUiState()) {
    bootstrap();
  }

  final PokemonPrefetchService _service;
  bool _started = false;

  Future<void> bootstrap() async {
    if (_started) return;
    _started = true;

    final hasCache = await _service.hasCachedData;

    if (!_service.needsSync) {
      state = const PrefetchUiState(status: PrefetchUiStatus.ready);
      return;
    }

    // First launch (no cache): block UI until download finishes.
    // Later refresh (stale cache): open app and refresh in background.
    if (hasCache) {
      state = const PrefetchUiState(
        status: PrefetchUiStatus.ready,
        isBackgroundRefresh: true,
      );
      await _runSync(force: true, background: true);
      return;
    }

    state = const PrefetchUiState(status: PrefetchUiStatus.downloading);
    await _runSync(force: true, background: false);
  }

  Future<void> retry() async {
    state = const PrefetchUiState(status: PrefetchUiStatus.downloading);
    await _runSync(force: true, background: false);
  }

  Future<void> forceRefresh({bool blocking = true}) async {
    if (blocking) {
      state = state.copyWith(
        status: PrefetchUiStatus.downloading,
        isBackgroundRefresh: false,
        downloaded: 0,
        total: 0,
        clearMessage: true,
      );
      await _runSync(force: true, background: false);
      return;
    }

    state = state.copyWith(
      status: PrefetchUiStatus.ready,
      isBackgroundRefresh: true,
      downloaded: 0,
      total: 0,
      clearMessage: true,
    );
    await _runSync(force: true, background: true);
  }

  Future<void> _runSync({
    required bool force,
    required bool background,
  }) async {
    try {
      final result = await _service.sync(
        force: force,
        onProgress: (downloaded, total) {
          if (!mounted) return;
          state = state.copyWith(
            status: background
                ? PrefetchUiStatus.ready
                : PrefetchUiStatus.downloading,
            downloaded: downloaded,
            total: total,
            isBackgroundRefresh: background,
            clearMessage: true,
          );
        },
      );

      if (!mounted) return;

      switch (result.status) {
        case PrefetchStatus.skipped:
        case PrefetchStatus.offlineWithCache:
        case PrefetchStatus.completed:
          state = PrefetchUiState(
            status: PrefetchUiStatus.ready,
            downloaded: result.downloaded,
            total: result.total,
            isBackgroundRefresh: false,
          );
      }
    } catch (e) {
      if (!mounted) return;
      final hasCache = await _service.hasCachedData;
      if (hasCache) {
        state = PrefetchUiState(
          status: PrefetchUiStatus.ready,
          message: mapExceptionToFailure(e).message,
        );
      } else {
        state = PrefetchUiState(
          status: PrefetchUiStatus.error,
          message: mapExceptionToFailure(e).message,
        );
      }
    }
  }
}

final prefetchProvider =
    StateNotifierProvider<PrefetchNotifier, PrefetchUiState>((ref) {
  ref.watch(pokemonLocalDataSourceProvider);
  return PrefetchNotifier(ref.watch(pokemonPrefetchServiceProvider));
});
