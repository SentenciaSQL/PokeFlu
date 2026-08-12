import '../entities/evolution_chain.dart';
import '../entities/pokemon.dart';
import '../entities/pokemon_species.dart';

abstract class PokemonRepository {
  Future<PokemonListPage> getPokemonList({
    required int offset,
    required int limit,
  });

  Future<PokemonDetails> getPokemonDetails(String nameOrId);

  Future<PokemonSpecies> getPokemonSpecies(String nameOrId);

  Future<EvolutionChain> getEvolutionChain(String urlOrId);

  Future<List<Pokemon>> getPokemonByType(String type);

  Future<List<Pokemon>> getLegendaryPokemon();

  Future<List<Pokemon>> getMythicalPokemon();

  Future<int> getPokemonCount();

  Future<void> clearNetworkCache();
}

class PokemonListPage {
  const PokemonListPage({
    required this.pokemon,
    required this.totalCount,
    required this.offset,
    required this.limit,
    required this.hasMore,
  });

  final List<Pokemon> pokemon;
  final int totalCount;
  final int offset;
  final int limit;
  final bool hasMore;
}
