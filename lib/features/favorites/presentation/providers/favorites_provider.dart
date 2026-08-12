import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../pokemon/domain/entities/pokemon.dart';
import '../../data/repositories/favorites_repository_impl.dart';

final favoritesRepositoryProvider =
    FutureProvider<FavoritesRepository>((ref) async {
  return FavoritesRepositoryImpl.create();
});

final favoritesProvider = StreamProvider<List<FavoritePokemon>>((ref) async* {
  final repo = await ref.watch(favoritesRepositoryProvider.future);
  yield* repo.watchFavorites();
});

final isFavoriteProvider = Provider.family<bool, int>((ref, id) {
  final favorites = ref.watch(favoritesProvider).valueOrNull ?? const [];
  return favorites.any((f) => f.id == id);
});

class FavoritesController {
  FavoritesController(this._ref);

  final Ref _ref;

  Future<void> toggle(Pokemon pokemon) async {
    final repo = await _ref.read(favoritesRepositoryProvider.future);
    final isFav = await repo.isFavorite(pokemon.id);
    if (isFav) {
      await repo.removeFavorite(pokemon.id);
    } else {
      await repo.addFavorite(FavoritePokemon.fromPokemon(pokemon));
    }
  }
}

final favoritesControllerProvider = Provider<FavoritesController>((ref) {
  return FavoritesController(ref);
});
