import '../entities/pokemon.dart';
import '../entities/pokemon_species.dart';
import '../repositories/pokemon_repository.dart';

class GetPokemonList {
  const GetPokemonList(this._repository);

  final PokemonRepository _repository;

  Future<PokemonListPage> call({
    required int offset,
    int limit = 20,
  }) {
    return _repository.getPokemonList(offset: offset, limit: limit);
  }
}

class GetPokemonDetails {
  const GetPokemonDetails(this._repository);

  final PokemonRepository _repository;

  Future<PokemonDetails> call(String nameOrId) {
    return _repository.getPokemonDetails(nameOrId);
  }
}

class GetPokemonSpecies {
  const GetPokemonSpecies(this._repository);

  final PokemonRepository _repository;

  Future<PokemonSpecies> call(String nameOrId) =>
      _repository.getPokemonSpecies(nameOrId);
}

class SearchPokemon {
  const SearchPokemon(this._repository);

  final PokemonRepository _repository;

  Future<PokemonDetails> call(String query) {
    final trimmed = query.trim().toLowerCase();
    return _repository.getPokemonDetails(trimmed);
  }
}

class GetPokemonByType {
  const GetPokemonByType(this._repository);

  final PokemonRepository _repository;

  Future<List<Pokemon>> call(String type) {
    return _repository.getPokemonByType(type);
  }
}
