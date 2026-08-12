import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/helpers.dart';
import '../models/evolution_chain_model.dart';
import '../models/pokemon_details_model.dart';
import '../models/pokemon_list_item_model.dart';
import '../models/pokemon_species_model.dart';

abstract class PokemonRemoteDataSource {
  Future<PokemonListResponseModel> getPokemonList({
    required int offset,
    required int limit,
  });

  Future<PokemonDetailsModel> getPokemonDetails(String nameOrId);

  Future<PokemonSpeciesModel> getPokemonSpecies(String nameOrId);

  Future<EvolutionChainModel> getEvolutionChainByUrl(String url);

  Future<EvolutionChainModel> getEvolutionChainById(int id);

  Future<TypePokemonResponse> getPokemonByType(String type);

  Future<PokemonListResponseModel> getSpeciesList({
    required int offset,
    required int limit,
  });
}

class TypePokemonResponse {
  const TypePokemonResponse({required this.pokemon});

  final List<NamedApiResource> pokemon;
}

class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  PokemonRemoteDataSourceImpl(this._client);

  final DioClient _client;

  @override
  Future<PokemonListResponseModel> getPokemonList({
    required int offset,
    required int limit,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiConstants.pokemonEndpoint,
      queryParameters: {'offset': offset, 'limit': limit},
    );
    return PokemonListResponseModel.fromJson(response.data!);
  }

  @override
  Future<PokemonDetailsModel> getPokemonDetails(String nameOrId) async {
    final response = await _client.get<Map<String, dynamic>>(
      '${ApiConstants.pokemonEndpoint}/${nameOrId.toLowerCase()}',
    );
    return PokemonDetailsModel.fromJson(response.data!);
  }

  @override
  Future<PokemonSpeciesModel> getPokemonSpecies(String nameOrId) async {
    final response = await _client.get<Map<String, dynamic>>(
      '${ApiConstants.pokemonSpeciesEndpoint}/${nameOrId.toLowerCase()}',
    );
    return PokemonSpeciesModel.fromJson(response.data!);
  }

  @override
  Future<EvolutionChainModel> getEvolutionChainByUrl(String url) async {
    final id = extractIdFromUrl(url);
    if (id == null) {
      // Absolute URL – strip base if needed
      final path = url.replaceFirst(ApiConstants.baseUrl, '');
      final response = await _client.get<Map<String, dynamic>>(path);
      return EvolutionChainModel.fromJson(response.data!);
    }
    return getEvolutionChainById(id);
  }

  @override
  Future<EvolutionChainModel> getEvolutionChainById(int id) async {
    final response = await _client.get<Map<String, dynamic>>(
      '${ApiConstants.evolutionChainEndpoint}/$id',
    );
    return EvolutionChainModel.fromJson(response.data!);
  }

  @override
  Future<TypePokemonResponse> getPokemonByType(String type) async {
    final response = await _client.get<Map<String, dynamic>>(
      '${ApiConstants.typeEndpoint}/${type.toLowerCase()}',
    );
    final pokemonList = (response.data!['pokemon'] as List<dynamic>)
        .map(
          (e) => NamedApiResource.fromJson(
            (e as Map<String, dynamic>)['pokemon'] as Map<String, dynamic>,
          ),
        )
        .toList();
    return TypePokemonResponse(pokemon: pokemonList);
  }

  @override
  Future<PokemonListResponseModel> getSpeciesList({
    required int offset,
    required int limit,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiConstants.pokemonSpeciesEndpoint,
      queryParameters: {'offset': offset, 'limit': limit},
    );
    return PokemonListResponseModel.fromJson(response.data!);
  }
}
