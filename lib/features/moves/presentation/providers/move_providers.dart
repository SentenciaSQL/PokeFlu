import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/network_providers.dart';
import '../../../../core/utils/helpers.dart';
import '../../../pokemon/data/models/ability_model.dart';
import '../../data/datasources/move_remote_datasource.dart';
import '../../data/models/move_model.dart';

final moveRemoteDataSourceProvider = Provider<MoveRemoteDataSource>((ref) {
  return MoveRemoteDataSourceImpl(ref.watch(dioClientProvider));
});

final abilityRemoteDataSourceProvider =
    Provider<AbilityRemoteDataSource>((ref) {
  return AbilityRemoteDataSourceImpl(ref.watch(dioClientProvider));
});

final moveDetailsProvider =
    FutureProvider.family<MoveDetails, String>((ref, id) async {
  final model = await ref.watch(moveRemoteDataSourceProvider).getMove(id);
  return model.toEntity();
});

final abilityDetailsProvider =
    FutureProvider.family<Ability, AbilityRequest>((ref, request) async {
  final model =
      await ref.watch(abilityRemoteDataSourceProvider).getAbility(request.name);
  return model.toEntity(isHidden: request.isHidden);
});

class AbilityRequest {
  const AbilityRequest({required this.name, this.isHidden = false});

  final String name;
  final bool isHidden;

  @override
  bool operator ==(Object other) =>
      other is AbilityRequest &&
      other.name == name &&
      other.isHidden == isHidden;

  @override
  int get hashCode => Object.hash(name, isHidden);
}

class MovesListState {
  const MovesListState({
    this.items = const [],
    this.offset = 0,
    this.hasMore = true,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.query = '',
  });

  final List<NamedMoveRef> items;
  final int offset;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final String query;

  MovesListState copyWith({
    List<NamedMoveRef>? items,
    int? offset,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    String? query,
    bool clearError = false,
  }) {
    return MovesListState(
      items: items ?? this.items,
      offset: offset ?? this.offset,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : error ?? this.error,
      query: query ?? this.query,
    );
  }
}

class NamedMoveRef {
  const NamedMoveRef({required this.name, required this.id});

  final String name;
  final int id;
}

class MovesListNotifier extends StateNotifier<MovesListState> {
  MovesListNotifier(this._remote) : super(const MovesListState()) {
    loadInitial();
  }

  final MoveRemoteDataSource _remote;
  final Debouncer _debouncer = Debouncer();
  bool _inFlight = false;

  Future<void> loadInitial() async {
    if (_inFlight) return;
    _inFlight = true;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final page = await _remote.getMoveList(offset: 0, limit: 40);
      state = state.copyWith(
        items: page.results
            .map(
              (r) => NamedMoveRef(
                name: r.name,
                id: extractIdFromUrl(r.url) ?? 0,
              ),
            )
            .toList(),
        offset: page.results.length,
        hasMore: page.next != null,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    } finally {
      _inFlight = false;
    }
  }

  Future<void> loadMore() async {
    if (_inFlight || !state.hasMore || state.query.isNotEmpty) return;
    _inFlight = true;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    try {
      final page =
          await _remote.getMoveList(offset: state.offset, limit: 40);
      final next = page.results
          .map(
            (r) => NamedMoveRef(
              name: r.name,
              id: extractIdFromUrl(r.url) ?? 0,
            ),
          )
          .toList();
      state = state.copyWith(
        items: [...state.items, ...next],
        offset: state.offset + next.length,
        hasMore: page.next != null,
        isLoadingMore: false,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    } finally {
      _inFlight = false;
    }
  }

  void onSearchChanged(String query) {
    state = state.copyWith(query: query);
    _debouncer.run(() => _search(query.trim().toLowerCase()));
  }

  Future<void> _search(String query) async {
    if (query.isEmpty) {
      await loadInitial();
      return;
    }
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final move = await _remote.getMove(query);
      state = state.copyWith(
        items: [NamedMoveRef(name: move.name, id: move.id)],
        hasMore: false,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        items: const [],
        isLoading: false,
        error: 'Move not found.',
        hasMore: false,
      );
    }
  }

  @override
  void dispose() {
    _debouncer.dispose();
    super.dispose();
  }
}

final movesListProvider =
    StateNotifierProvider<MovesListNotifier, MovesListState>((ref) {
  return MovesListNotifier(ref.watch(moveRemoteDataSourceProvider));
});
