import 'package:equatable/equatable.dart';

class PokemonSpecies extends Equatable {
  const PokemonSpecies({
    required this.id,
    required this.name,
    required this.description,
    required this.isLegendary,
    required this.isMythical,
    required this.captureRate,
    required this.baseHappiness,
    required this.genderRate,
    this.generation,
    this.habitat,
    this.growthRate,
    this.eggGroups = const [],
    this.evolutionChainUrl,
    this.varieties = const [],
  });

  final int id;
  final String name;
  final String description;
  final bool isLegendary;
  final bool isMythical;
  final int captureRate;
  final int baseHappiness;
  final int genderRate;
  final String? generation;
  final String? habitat;
  final String? growthRate;
  final List<String> eggGroups;
  final String? evolutionChainUrl;
  final List<SpeciesVariety> varieties;

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        isLegendary,
        isMythical,
        captureRate,
        baseHappiness,
        genderRate,
        generation,
        habitat,
        growthRate,
        eggGroups,
        evolutionChainUrl,
        varieties,
      ];
}

class SpeciesVariety extends Equatable {
  const SpeciesVariety({
    required this.name,
    required this.isDefault,
    required this.pokemonUrl,
  });

  final String name;
  final bool isDefault;
  final String pokemonUrl;

  @override
  List<Object?> get props => [name, isDefault, pokemonUrl];
}
