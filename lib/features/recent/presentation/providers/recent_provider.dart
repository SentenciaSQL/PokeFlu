import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../favorites/data/repositories/favorites_repository_impl.dart';
import '../../../pokemon/domain/entities/pokemon.dart';
import '../../data/repositories/recently_viewed_repository_impl.dart';

final recentlyViewedRepositoryProvider =
    FutureProvider<RecentlyViewedRepository>((ref) async {
  return RecentlyViewedRepositoryImpl.create();
});

final recentlyViewedProvider =
    StreamProvider<List<FavoritePokemon>>((ref) async* {
  final repo = await ref.watch(recentlyViewedRepositoryProvider.future);
  yield* repo.watch();
});

final recentlyViewedControllerProvider =
    Provider<RecentlyViewedController>((ref) {
  return RecentlyViewedController(ref);
});

class RecentlyViewedController {
  RecentlyViewedController(this._ref);

  final Ref _ref;

  Future<void> track(Pokemon pokemon) async {
    final repo = await _ref.read(recentlyViewedRepositoryProvider.future);
    await repo.add(pokemon);
  }
}
