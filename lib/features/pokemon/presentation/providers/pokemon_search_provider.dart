import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/helpers.dart';
import '../../domain/entities/pokemon.dart';
import '../../domain/usecases/pokemon_usecases.dart';
import 'pokemon_list_provider.dart';

enum SearchStatus { idle, loading, success, notFound, error }

class PokemonSearchState {
  const PokemonSearchState({
    this.query = '',
    this.status = SearchStatus.idle,
    this.result,
    this.failure,
  });

  final String query;
  final SearchStatus status;
  final Pokemon? result;
  final Failure? failure;

  PokemonSearchState copyWith({
    String? query,
    SearchStatus? status,
    Pokemon? result,
    Failure? failure,
    bool clearResult = false,
    bool clearFailure = false,
  }) {
    return PokemonSearchState(
      query: query ?? this.query,
      status: status ?? this.status,
      result: clearResult ? null : result ?? this.result,
      failure: clearFailure ? null : failure ?? this.failure,
    );
  }
}

class PokemonSearchNotifier extends StateNotifier<PokemonSearchState> {
  PokemonSearchNotifier(this._search) : super(const PokemonSearchState());

  final SearchPokemon _search;
  final Debouncer _debouncer = Debouncer();
  int _requestId = 0;

  void onQueryChanged(String value) {
    final trimmed = value.trim();
    state = state.copyWith(query: value);

    if (trimmed.isEmpty) {
      _requestId++;
      state = const PokemonSearchState();
      return;
    }

    _debouncer.run(() => _execute(trimmed));
  }

  void clear() {
    _requestId++;
    state = const PokemonSearchState();
  }

  Future<void> _execute(String query) async {
    final id = ++_requestId;
    state = state.copyWith(
      status: SearchStatus.loading,
      clearResult: true,
      clearFailure: true,
    );

    try {
      final details = await _search(query);
      if (id != _requestId) return;
      state = state.copyWith(
        status: SearchStatus.success,
        result: details.toPokemon(),
      );
    } catch (e) {
      if (id != _requestId) return;
      final failure = mapExceptionToFailure(e);
      final isNotFound = failure is NotFoundFailure;
      state = state.copyWith(
        status: isNotFound ? SearchStatus.notFound : SearchStatus.error,
        failure: failure,
        clearResult: true,
      );
    }
  }

  @override
  void dispose() {
    _debouncer.dispose();
    super.dispose();
  }
}

final searchPokemonUseCaseProvider = Provider<SearchPokemon>((ref) {
  return SearchPokemon(ref.watch(pokemonRepositoryProvider));
});

final pokemonSearchProvider =
    StateNotifierProvider<PokemonSearchNotifier, PokemonSearchState>((ref) {
  ref.watch(pokemonLocalDataSourceProvider);
  return PokemonSearchNotifier(ref.watch(searchPokemonUseCaseProvider));
});

/// Type filter
class PokemonTypeFilterNotifier extends StateNotifier<String?> {
  PokemonTypeFilterNotifier() : super(null);

  static const types = [
    'normal',
    'fire',
    'water',
    'electric',
    'grass',
    'ice',
    'fighting',
    'poison',
    'ground',
    'flying',
    'psychic',
    'bug',
    'rock',
    'ghost',
    'dragon',
    'dark',
    'steel',
    'fairy',
  ];

  void select(String? type) {
    state = type?.toLowerCase();
  }

  void clear() => state = null;
}

final pokemonTypeFilterProvider =
    StateNotifierProvider<PokemonTypeFilterNotifier, String?>((ref) {
  return PokemonTypeFilterNotifier();
});

final pokemonByTypeProvider =
    FutureProvider.family<List<Pokemon>, String>((ref, type) async {
  ref.watch(pokemonLocalDataSourceProvider);
  return ref.watch(pokemonRepositoryProvider).getPokemonByType(type);
});

final legendaryFilterProvider = StateProvider<bool>((ref) => false);
final mythicalFilterProvider = StateProvider<bool>((ref) => false);

final legendaryPokemonProvider = FutureProvider<List<Pokemon>>((ref) async {
  ref.watch(pokemonLocalDataSourceProvider);
  return ref.watch(pokemonRepositoryProvider).getLegendaryPokemon();
});

final mythicalPokemonProvider = FutureProvider<List<Pokemon>>((ref) async {
  ref.watch(pokemonLocalDataSourceProvider);
  return ref.watch(pokemonRepositoryProvider).getMythicalPokemon();
});
