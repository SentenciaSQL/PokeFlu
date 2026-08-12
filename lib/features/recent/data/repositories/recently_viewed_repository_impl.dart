import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../favorites/data/repositories/favorites_repository_impl.dart';
import '../../../pokemon/domain/entities/pokemon.dart';

abstract class RecentlyViewedRepository {
  Future<List<FavoritePokemon>> getRecentlyViewed();
  Future<void> add(Pokemon pokemon);
  Stream<List<FavoritePokemon>> watch();
}

class RecentlyViewedRepositoryImpl implements RecentlyViewedRepository {
  RecentlyViewedRepositoryImpl(this._box);

  final Box<String> _box;

  static Future<RecentlyViewedRepositoryImpl> create() async {
    final box = await Hive.openBox<String>(StorageKeys.recentlyViewedBox);
    return RecentlyViewedRepositoryImpl(box);
  }

  List<FavoritePokemon> _read() {
    final raw = _box.get('items');
    if (raw == null) return const [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => FavoritePokemon.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<FavoritePokemon>> getRecentlyViewed() async => _read();

  @override
  Future<void> add(Pokemon pokemon) async {
    final current = _read()
        .where((p) => p.id != pokemon.id)
        .toList();
    current.insert(0, FavoritePokemon.fromPokemon(pokemon));
    final trimmed = current.take(ApiConstants.maxRecentlyViewed).toList();
    await _box.put(
      'items',
      jsonEncode(trimmed.map((e) => e.toJson()).toList()),
    );
  }

  @override
  Stream<List<FavoritePokemon>> watch() async* {
    yield _read();
    yield* _box.watch().map((_) => _read());
  }
}
