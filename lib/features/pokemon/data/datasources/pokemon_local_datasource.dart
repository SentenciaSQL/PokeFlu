import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/pokemon_details_model.dart';
import '../models/pokemon_list_item_model.dart';
import '../models/pokemon_species_model.dart';

abstract class PokemonLocalDataSource {
  Future<void> cachePokemonList(String key, PokemonListResponseModel list);
  Future<PokemonListResponseModel?> getCachedPokemonList(String key);

  Future<void> cachePokemonDetails(PokemonDetailsModel details);
  Future<PokemonDetailsModel?> getCachedPokemonDetails(String nameOrId);

  Future<void> cacheSpecies(PokemonSpeciesModel species);
  Future<PokemonSpeciesModel?> getCachedSpecies(String nameOrId);

  Future<void> cacheTypePokemon(String type, List<NamedApiResource> pokemon);
  Future<List<NamedApiResource>?> getCachedTypePokemon(String type);

  Future<void> clearNetworkCache();
}

class PokemonLocalDataSourceImpl implements PokemonLocalDataSource {
  PokemonLocalDataSourceImpl({
    required Box<String> listBox,
    required Box<String> detailsBox,
    required Box<String> speciesBox,
  })  : _listBox = listBox,
        _detailsBox = detailsBox,
        _speciesBox = speciesBox;

  final Box<String> _listBox;
  final Box<String> _detailsBox;
  final Box<String> _speciesBox;

  static Future<PokemonLocalDataSourceImpl> create() async {
    final listBox =
        await Hive.openBox<String>(StorageKeys.listCacheBox);
    final detailsBox =
        await Hive.openBox<String>(StorageKeys.pokemonCacheBox);
    final speciesBox =
        await Hive.openBox<String>(StorageKeys.speciesCacheBox);
    return PokemonLocalDataSourceImpl(
      listBox: listBox,
      detailsBox: detailsBox,
      speciesBox: speciesBox,
    );
  }

  @override
  Future<void> cachePokemonList(
    String key,
    PokemonListResponseModel list,
  ) async {
    try {
      await _listBox.put(key, jsonEncode(list.toJson()));
    } catch (e) {
      throw CacheException('Failed to cache Pokémon list.', e);
    }
  }

  @override
  Future<PokemonListResponseModel?> getCachedPokemonList(String key) async {
    try {
      final raw = _listBox.get(key);
      if (raw == null) return null;
      return PokemonListResponseModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (e) {
      throw CacheException('Failed to read cached Pokémon list.', e);
    }
  }

  @override
  Future<void> cachePokemonDetails(PokemonDetailsModel details) async {
    try {
      final json = jsonEncode(details.toJson());
      await _detailsBox.put(details.id.toString(), json);
      await _detailsBox.put(details.name.toLowerCase(), json);
    } catch (e) {
      throw CacheException('Failed to cache Pokémon details.', e);
    }
  }

  @override
  Future<PokemonDetailsModel?> getCachedPokemonDetails(
    String nameOrId,
  ) async {
    try {
      final raw = _detailsBox.get(nameOrId.toLowerCase());
      if (raw == null) return null;
      return PokemonDetailsModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (e) {
      throw CacheException('Failed to read cached Pokémon details.', e);
    }
  }

  @override
  Future<void> cacheSpecies(PokemonSpeciesModel species) async {
    try {
      final json = jsonEncode(species.toJson());
      await _speciesBox.put(species.id.toString(), json);
      await _speciesBox.put(species.name.toLowerCase(), json);
    } catch (e) {
      throw CacheException('Failed to cache species.', e);
    }
  }

  @override
  Future<PokemonSpeciesModel?> getCachedSpecies(String nameOrId) async {
    try {
      final raw = _speciesBox.get(nameOrId.toLowerCase());
      if (raw == null) return null;
      return PokemonSpeciesModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (e) {
      throw CacheException('Failed to read cached species.', e);
    }
  }

  @override
  Future<void> cacheTypePokemon(
    String type,
    List<NamedApiResource> pokemon,
  ) async {
    try {
      await _listBox.put(
        'type_${type.toLowerCase()}',
        jsonEncode(pokemon.map((e) => e.toJson()).toList()),
      );
    } catch (e) {
      throw CacheException('Failed to cache type Pokémon.', e);
    }
  }

  @override
  Future<List<NamedApiResource>?> getCachedTypePokemon(String type) async {
    try {
      final raw = _listBox.get('type_${type.toLowerCase()}');
      if (raw == null) return null;
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => NamedApiResource.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw CacheException('Failed to read cached type Pokémon.', e);
    }
  }

  @override
  Future<void> clearNetworkCache() async {
    try {
      await _listBox.clear();
      await _detailsBox.clear();
      await _speciesBox.clear();
    } catch (e) {
      throw CacheException('Failed to clear cache.', e);
    }
  }
}
