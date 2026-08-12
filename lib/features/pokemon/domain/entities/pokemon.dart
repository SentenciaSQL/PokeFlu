import 'package:equatable/equatable.dart';

/// Lightweight Pokémon representation for lists and cards.
class Pokemon extends Equatable {
  const Pokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    this.shinyImageUrl,
  });

  final int id;
  final String name;
  final String imageUrl;
  final String? shinyImageUrl;
  final List<String> types;

  @override
  List<Object?> get props => [id, name, imageUrl, shinyImageUrl, types];
}

class PokemonStat extends Equatable {
  const PokemonStat({required this.name, required this.value});

  final String name;
  final int value;

  @override
  List<Object?> get props => [name, value];
}

class PokemonAbilityInfo extends Equatable {
  const PokemonAbilityInfo({
    required this.name,
    required this.isHidden,
    this.url,
  });

  final String name;
  final bool isHidden;
  final String? url;

  @override
  List<Object?> get props => [name, isHidden, url];
}

class PokemonMoveInfo extends Equatable {
  const PokemonMoveInfo({
    required this.name,
    required this.url,
    this.learnMethod,
    this.levelLearnedAt,
  });

  final String name;
  final String url;
  final String? learnMethod;
  final int? levelLearnedAt;

  @override
  List<Object?> get props => [name, url, learnMethod, levelLearnedAt];
}

class PokemonSprites extends Equatable {
  const PokemonSprites({
    this.frontDefault,
    this.backDefault,
    this.frontShiny,
    this.backShiny,
    this.frontFemale,
    this.backFemale,
    this.frontShinyFemale,
    this.backShinyFemale,
    this.officialArtwork,
    this.officialArtworkShiny,
  });

  final String? frontDefault;
  final String? backDefault;
  final String? frontShiny;
  final String? backShiny;
  final String? frontFemale;
  final String? backFemale;
  final String? frontShinyFemale;
  final String? backShinyFemale;
  final String? officialArtwork;
  final String? officialArtworkShiny;

  @override
  List<Object?> get props => [
        frontDefault,
        backDefault,
        frontShiny,
        backShiny,
        frontFemale,
        backFemale,
        frontShinyFemale,
        backShinyFemale,
        officialArtwork,
        officialArtworkShiny,
      ];
}

class PokemonFormRef extends Equatable {
  const PokemonFormRef({
    required this.name,
    required this.url,
    this.pokemonId,
  });

  final String name;
  final String url;
  final int? pokemonId;

  @override
  List<Object?> get props => [name, url, pokemonId];
}

/// Full Pokémon details.
class PokemonDetails extends Equatable {
  const PokemonDetails({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.baseExperience,
    required this.types,
    required this.abilities,
    required this.stats,
    required this.moves,
    required this.sprites,
    this.forms = const [],
    this.speciesUrl,
  });

  final int id;
  final String name;
  final int height;
  final int weight;
  final int baseExperience;
  final List<String> types;
  final List<PokemonAbilityInfo> abilities;
  final List<PokemonStat> stats;
  final List<PokemonMoveInfo> moves;
  final PokemonSprites sprites;
  final List<PokemonFormRef> forms;
  final String? speciesUrl;

  String get imageUrl =>
      sprites.officialArtwork ??
      sprites.frontDefault ??
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

  String get shinyImageUrl =>
      sprites.officialArtworkShiny ??
      sprites.frontShiny ??
      imageUrl;

  Pokemon toPokemon() => Pokemon(
        id: id,
        name: name,
        imageUrl: imageUrl,
        shinyImageUrl: shinyImageUrl,
        types: types,
      );

  @override
  List<Object?> get props => [
        id,
        name,
        height,
        weight,
        baseExperience,
        types,
        abilities,
        stats,
        moves,
        sprites,
        forms,
        speciesUrl,
      ];
}
