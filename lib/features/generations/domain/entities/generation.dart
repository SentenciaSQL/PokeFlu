import 'package:equatable/equatable.dart';

class Generation extends Equatable {
  const Generation({
    required this.id,
    required this.name,
    required this.pokemonSpecies,
    this.mainRegion,
  });

  final int id;
  final String name;
  final String? mainRegion;
  final List<GenerationPokemonRef> pokemonSpecies;

  @override
  List<Object?> get props => [id, name, mainRegion, pokemonSpecies];
}

class GenerationPokemonRef extends Equatable {
  const GenerationPokemonRef({
    required this.name,
    required this.url,
    required this.id,
  });

  final String name;
  final String url;
  final int id;

  @override
  List<Object?> get props => [name, url, id];
}
