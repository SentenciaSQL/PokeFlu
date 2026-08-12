import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_providers.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../data/datasources/pokemon_local_datasource.dart';
import '../../data/datasources/pokemon_remote_datasource.dart';
import '../../data/repositories/pokemon_repository_impl.dart';
import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../../domain/usecases/pokemon_usecases.dart';

final pokemonLocalDataSourceProvider =
    FutureProvider<PokemonLocalDataSource>((ref) async {
  return PokemonLocalDataSourceImpl.create();
});

final pokemonRemoteDataSourceProvider = Provider<PokemonRemoteDataSource>((ref) {
  return PokemonRemoteDataSourceImpl(ref.watch(dioClientProvider));
});

final pokemonRepositoryProvider = Provider<PokemonRepository>((ref) {
  final local = ref.watch(pokemonLocalDataSourceProvider).requireValue;
  return PokemonRepositoryImpl(
    remote: ref.watch(pokemonRemoteDataSourceProvider),
    local: local,
    prefs: ref.watch(sharedPreferencesProvider),
  );
});

final getPokemonListProvider = Provider<GetPokemonList>((ref) {
  return GetPokemonList(ref.watch(pokemonRepositoryProvider));
});

final getPokemonDetailsProvider = Provider<GetPokemonDetails>((ref) {
  return GetPokemonDetails(ref.watch(pokemonRepositoryProvider));
});

enum PokemonListStatus {
  initialLoading,
  loadingMore,
  success,
  paginationError,
  error,
}

class PokemonListState {
  const PokemonListState({
    this.status = PokemonListStatus.initialLoading,
    this.pokemon = const [],
    this.offset = 0,
    this.hasMore = true,
    this.failure,
    this.paginationFailure,
    this.isLoadingMore = false,
  });

  final PokemonListStatus status;
  final List<Pokemon> pokemon;
  final int offset;
  final bool hasMore;
  final Failure? failure;
  final Failure? paginationFailure;
  final bool isLoadingMore;

  PokemonListState copyWith({
    PokemonListStatus? status,
    List<Pokemon>? pokemon,
    int? offset,
    bool? hasMore,
    Failure? failure,
    Failure? paginationFailure,
    bool clearFailure = false,
    bool clearPaginationFailure = false,
    bool? isLoadingMore,
  }) {
    return PokemonListState(
      status: status ?? this.status,
      pokemon: pokemon ?? this.pokemon,
      offset: offset ?? this.offset,
      hasMore: hasMore ?? this.hasMore,
      failure: clearFailure ? null : failure ?? this.failure,
      paginationFailure: clearPaginationFailure
          ? null
          : paginationFailure ?? this.paginationFailure,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class PokemonListNotifier extends StateNotifier<PokemonListState> {
  PokemonListNotifier(this._getPokemonList) : super(const PokemonListState());

  final GetPokemonList _getPokemonList;
  static const int pageSize = 20;
  bool _requestInFlight = false;

  Future<void> loadInitial() async {
    if (_requestInFlight) return;
    _requestInFlight = true;
    state = const PokemonListState(status: PokemonListStatus.initialLoading);
    try {
      final page = await _getPokemonList(offset: 0, limit: pageSize);
      state = PokemonListState(
        status: PokemonListStatus.success,
        pokemon: page.pokemon,
        offset: page.pokemon.length,
        hasMore: page.hasMore,
      );
    } catch (e) {
      state = PokemonListState(
        status: PokemonListStatus.error,
        failure: mapExceptionToFailure(e),
      );
    } finally {
      _requestInFlight = false;
    }
  }

  Future<void> refresh() async {
    if (_requestInFlight) return;
    _requestInFlight = true;
    try {
      final page = await _getPokemonList(offset: 0, limit: pageSize);
      state = PokemonListState(
        status: PokemonListStatus.success,
        pokemon: page.pokemon,
        offset: page.pokemon.length,
        hasMore: page.hasMore,
      );
    } catch (e) {
      if (state.pokemon.isEmpty) {
        state = PokemonListState(
          status: PokemonListStatus.error,
          failure: mapExceptionToFailure(e),
        );
      } else {
        state = state.copyWith(
          status: PokemonListStatus.success,
          paginationFailure: mapExceptionToFailure(e),
        );
      }
    } finally {
      _requestInFlight = false;
    }
  }

  Future<void> loadMore() async {
    if (_requestInFlight ||
        !state.hasMore ||
        state.status == PokemonListStatus.initialLoading ||
        state.isLoadingMore) {
      return;
    }

    _requestInFlight = true;
    state = state.copyWith(
      status: PokemonListStatus.loadingMore,
      isLoadingMore: true,
      clearPaginationFailure: true,
    );

    try {
      final page = await _getPokemonList(
        offset: state.offset,
        limit: pageSize,
      );

      // Avoid duplicates if overlapping pages somehow occur.
      final existingIds = state.pokemon.map((p) => p.id).toSet();
      final fresh =
          page.pokemon.where((p) => !existingIds.contains(p.id)).toList();

      final merged = [...state.pokemon, ...fresh];
      state = state.copyWith(
        status: PokemonListStatus.success,
        pokemon: merged,
        offset: merged.length,
        hasMore: page.hasMore,
        isLoadingMore: false,
        clearPaginationFailure: true,
      );
    } catch (e) {
      state = state.copyWith(
        status: PokemonListStatus.paginationError,
        paginationFailure: mapExceptionToFailure(e),
        isLoadingMore: false,
      );
    } finally {
      _requestInFlight = false;
    }
  }
}

final pokemonListProvider =
    StateNotifierProvider<PokemonListNotifier, PokemonListState>((ref) {
  // Wait until local cache is ready.
  ref.watch(pokemonLocalDataSourceProvider);
  return PokemonListNotifier(ref.watch(getPokemonListProvider));
});

final pokemonDetailsProvider =
    FutureProvider.family<PokemonDetails, String>((ref, id) async {
  ref.watch(pokemonLocalDataSourceProvider);
  return ref.watch(getPokemonDetailsProvider)(id);
});
