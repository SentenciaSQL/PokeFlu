import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/cache/cache_policy.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/helpers.dart';
import '../../domain/entities/evolution_chain.dart';
import '../../domain/entities/pokemon.dart';
import '../../domain/entities/pokemon_species.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../datasources/pokemon_local_datasource.dart';
import '../datasources/pokemon_remote_datasource.dart';
import '../models/pokemon_list_item_model.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  PokemonRepositoryImpl({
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

  /// After the first successful prefetch, prefer Hive for reads.
  /// Freshness (30 days) only controls when [PokemonPrefetchService] re-syncs.
  bool get _preferLocalCache => CachePolicy.lastSyncAt(_prefs) != null;

  Future<bool> get _isOnline async {
    final results = await _connectivity.checkConnectivity();
    return results.isNotEmpty &&
        !results.every((r) => r == ConnectivityResult.none);
  }

  @override
  Future<PokemonListPage> getPokemonList({
    required int offset,
    required int limit,
  }) async {
    final cacheKey = 'list_${offset}_$limit';
    final online = await _isOnline;

    // Prefer local data after the initial (or periodic) prefetch.
    if (_preferLocalCache) {
      final cached = await _tryCachedList(cacheKey, offset, limit);
      if (cached != null && cached.pokemon.isNotEmpty) {
        return cached;
      }
    }

    if (online) {
      try {
        final response = await _remote.getPokemonList(
          offset: offset,
          limit: limit,
        );
        await _local.cachePokemonList(cacheKey, response);

        final details = await Future.wait(
          response.results.map((item) async {
            final id = extractIdFromUrl(item.url);
            final key = id?.toString() ?? item.name;
            try {
              final cached = await _local.getCachedPokemonDetails(key);
              if (cached != null && _preferLocalCache) {
                return cached.toPokemon();
              }
            } catch (_) {}
            final model = await _remote.getPokemonDetails(key);
            await _local.cachePokemonDetails(model);
            return model.toPokemon();
          }),
        );

        return PokemonListPage(
          pokemon: details,
          totalCount: response.count,
          offset: offset,
          limit: limit,
          hasMore: response.next != null,
        );
      } on AppException {
        final cached = await _tryCachedList(cacheKey, offset, limit);
        if (cached != null) return cached;
        rethrow;
      }
    }

    final cached = await _tryCachedList(cacheKey, offset, limit);
    if (cached != null) return cached;
    throw const NetworkException();
  }

  Future<PokemonListPage?> _tryCachedList(
    String cacheKey,
    int offset,
    int limit,
  ) async {
    try {
      final response = await _local.getCachedPokemonList(cacheKey);
      if (response == null) return null;

      final pokemon = <Pokemon>[];
      for (final item in response.results) {
        final id = extractIdFromUrl(item.url);
        final key = id?.toString() ?? item.name;
        final details = await _local.getCachedPokemonDetails(key);
        if (details != null) {
          pokemon.add(details.toPokemon());
        } else if (id != null) {
          pokemon.add(
            Pokemon(
              id: id,
              name: item.name,
              imageUrl: ApiConstants.officialArtworkUrl(id),
              types: const [],
            ),
          );
        }
      }

      return PokemonListPage(
        pokemon: pokemon,
        totalCount: response.count,
        offset: offset,
        limit: limit,
        hasMore: response.next != null,
      );
    } on CacheException {
      return null;
    }
  }

  @override
  Future<PokemonDetails> getPokemonDetails(String nameOrId) async {
    if (_preferLocalCache) {
      final cached = await _local.getCachedPokemonDetails(nameOrId);
      if (cached != null) return cached.toEntity();
    }

    final online = await _isOnline;
    if (online) {
      try {
        final model = await _remote.getPokemonDetails(nameOrId);
        await _local.cachePokemonDetails(model);
        return model.toEntity();
      } on AppException {
        final cached = await _local.getCachedPokemonDetails(nameOrId);
        if (cached != null) return cached.toEntity();
        rethrow;
      }
    }

    final cached = await _local.getCachedPokemonDetails(nameOrId);
    if (cached != null) return cached.toEntity();
    throw const NetworkException();
  }

  @override
  Future<PokemonSpecies> getPokemonSpecies(String nameOrId) async {
    if (_preferLocalCache) {
      final cached = await _local.getCachedSpecies(nameOrId);
      if (cached != null) return cached.toEntity();
    }

    final online = await _isOnline;
    if (online) {
      try {
        final model = await _remote.getPokemonSpecies(nameOrId);
        await _local.cacheSpecies(model);
        return model.toEntity();
      } on AppException {
        final cached = await _local.getCachedSpecies(nameOrId);
        if (cached != null) return cached.toEntity();
        rethrow;
      }
    }

    final cached = await _local.getCachedSpecies(nameOrId);
    if (cached != null) return cached.toEntity();
    throw const NetworkException();
  }

  @override
  Future<EvolutionChain> getEvolutionChain(String urlOrId) async {
    final online = await _isOnline;
    if (!online) {
      throw const NetworkException(
        'Evolution chains require an internet connection.',
      );
    }
    if (urlOrId.startsWith('http')) {
      return (await _remote.getEvolutionChainByUrl(urlOrId)).toEntity();
    }
    final id = int.tryParse(urlOrId);
    if (id != null) {
      return (await _remote.getEvolutionChainById(id)).toEntity();
    }
    return (await _remote.getEvolutionChainByUrl(urlOrId)).toEntity();
  }

  @override
  Future<List<Pokemon>> getPokemonByType(String type) async {
    final online = await _isOnline;
    List<NamedApiResource> resources;

    if (_preferLocalCache) {
      final cached = await _local.getCachedTypePokemon(type);
      if (cached != null && cached.isNotEmpty) {
        resources = cached;
        return _enrichTypePokemon(resources, type);
      }
    }

    if (online) {
      try {
        final response = await _remote.getPokemonByType(type);
        resources = response.pokemon;
        await _local.cacheTypePokemon(type, resources);
      } on AppException {
        resources = await _local.getCachedTypePokemon(type) ?? [];
        if (resources.isEmpty) rethrow;
      }
    } else {
      resources = await _local.getCachedTypePokemon(type) ?? [];
      if (resources.isEmpty) throw const NetworkException();
    }

    return _enrichTypePokemon(resources, type);
  }

  Future<List<Pokemon>> _enrichTypePokemon(
    List<NamedApiResource> resources,
    String type,
  ) async {
    final limited = resources.take(60).toList();
    final results = <Pokemon>[];
    for (final item in limited) {
      final id = extractIdFromUrl(item.url);
      final key = id?.toString() ?? item.name;
      try {
        final details = await getPokemonDetails(key);
        results.add(details.toPokemon());
      } catch (_) {
        if (id != null) {
          results.add(
            Pokemon(
              id: id,
              name: item.name,
              imageUrl: ApiConstants.officialArtworkUrl(id),
              types: [type.toLowerCase()],
            ),
          );
        }
      }
    }
    return results;
  }

  @override
  Future<List<Pokemon>> getLegendaryPokemon() =>
      _getSpeciesFlagged(isLegendary: true);

  @override
  Future<List<Pokemon>> getMythicalPokemon() =>
      _getSpeciesFlagged(isMythical: true);

  Future<List<Pokemon>> _getSpeciesFlagged({
    bool isLegendary = false,
    bool isMythical = false,
  }) async {
    final online = await _isOnline;
    if (!online) {
      throw const NetworkException();
    }

    final results = <Pokemon>[];
    var offset = 0;
    const limit = 100;

    while (results.length < 40 && offset < 1100) {
      final page = await _remote.getSpeciesList(offset: offset, limit: limit);
      for (final item in page.results) {
        try {
          final species = await getPokemonSpecies(item.name);
          final match = (isLegendary && species.isLegendary) ||
              (isMythical && species.isMythical);
          if (!match) continue;
          final details = await getPokemonDetails(item.name);
          results.add(details.toPokemon());
          if (results.length >= 40) break;
        } catch (_) {
          continue;
        }
      }
      if (page.next == null) break;
      offset += limit;
    }
    return results;
  }

  @override
  Future<int> getPokemonCount() async {
    if (_preferLocalCache) {
      final cached = await _local.getCachedPokemonList('count_meta');
      if (cached != null) return cached.count;
    }

    final online = await _isOnline;
    if (online) {
      final page = await _remote.getPokemonList(offset: 0, limit: 1);
      await _local.cachePokemonList('count_meta', page);
      return page.count;
    }
    final cached = await _local.getCachedPokemonList('count_meta');
    if (cached != null) return cached.count;
    return 1025;
  }

  @override
  Future<void> clearNetworkCache() async {
    await _local.clearNetworkCache();
    await CachePolicy.clearSyncMarker(_prefs);
  }
}
