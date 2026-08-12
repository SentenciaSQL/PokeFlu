import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pokemon_species.dart';
import 'pokemon_list_item_model.dart';

part 'pokemon_species_model.freezed.dart';
part 'pokemon_species_model.g.dart';

@freezed
class PokemonSpeciesModel with _$PokemonSpeciesModel {
  const PokemonSpeciesModel._();

  const factory PokemonSpeciesModel({
    required int id,
    required String name,
    @JsonKey(name: 'is_legendary') required bool isLegendary,
    @JsonKey(name: 'is_mythical') required bool isMythical,
    @JsonKey(name: 'capture_rate') required int captureRate,
    @JsonKey(name: 'base_happiness') int? baseHappiness,
    @JsonKey(name: 'gender_rate') required int genderRate,
    NamedApiResource? generation,
    NamedApiResource? habitat,
    @JsonKey(name: 'growth_rate') NamedApiResource? growthRate,
    @JsonKey(name: 'egg_groups') @Default([]) List<NamedApiResource> eggGroups,
    @JsonKey(name: 'flavor_text_entries')
    @Default([])
    List<FlavorTextEntryModel> flavorTextEntries,
    @JsonKey(name: 'evolution_chain') EvolutionChainRefModel? evolutionChain,
    @Default([]) List<VarietyModel> varieties,
  }) = _PokemonSpeciesModel;

  factory PokemonSpeciesModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonSpeciesModelFromJson(json);

  PokemonSpecies toEntity() {
    final englishEntries = flavorTextEntries
        .where((e) => e.language.name == 'en')
        .map((e) => e.flavorText.replaceAll(RegExp(r'\s+'), ' ').trim())
        .toSet()
        .toList();

    return PokemonSpecies(
      id: id,
      name: name,
      description: englishEntries.isNotEmpty
          ? englishEntries.first
          : 'No description available.',
      isLegendary: isLegendary,
      isMythical: isMythical,
      captureRate: captureRate,
      baseHappiness: baseHappiness ?? 0,
      genderRate: genderRate,
      generation: generation?.name,
      habitat: habitat?.name,
      growthRate: growthRate?.name,
      eggGroups: eggGroups.map((e) => e.name).toList(),
      evolutionChainUrl: evolutionChain?.url,
      varieties: varieties
          .map(
            (v) => SpeciesVariety(
              name: v.pokemon.name,
              isDefault: v.isDefault,
              pokemonUrl: v.pokemon.url,
            ),
          )
          .toList(),
    );
  }
}

@freezed
class FlavorTextEntryModel with _$FlavorTextEntryModel {
  const factory FlavorTextEntryModel({
    @JsonKey(name: 'flavor_text') required String flavorText,
    required NamedApiResource language,
    required NamedApiResource version,
  }) = _FlavorTextEntryModel;

  factory FlavorTextEntryModel.fromJson(Map<String, dynamic> json) =>
      _$FlavorTextEntryModelFromJson(json);
}

@freezed
class EvolutionChainRefModel with _$EvolutionChainRefModel {
  const factory EvolutionChainRefModel({
    required String url,
  }) = _EvolutionChainRefModel;

  factory EvolutionChainRefModel.fromJson(Map<String, dynamic> json) =>
      _$EvolutionChainRefModelFromJson(json);
}

@freezed
class VarietyModel with _$VarietyModel {
  const factory VarietyModel({
    @JsonKey(name: 'is_default') required bool isDefault,
    required NamedApiResource pokemon,
  }) = _VarietyModel;

  factory VarietyModel.fromJson(Map<String, dynamic> json) =>
      _$VarietyModelFromJson(json);
}
