import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pokemon.dart';
import 'pokemon_list_item_model.dart';

part 'pokemon_details_model.freezed.dart';
part 'pokemon_details_model.g.dart';

@freezed
class PokemonDetailsModel with _$PokemonDetailsModel {
  const PokemonDetailsModel._();

  const factory PokemonDetailsModel({
    required int id,
    required String name,
    required int height,
    required int weight,
    @JsonKey(name: 'base_experience') int? baseExperience,
    required List<PokemonTypeSlotModel> types,
    required List<PokemonAbilitySlotModel> abilities,
    required List<PokemonStatSlotModel> stats,
    required List<PokemonMoveSlotModel> moves,
    required PokemonSpritesModel sprites,
    @Default([]) List<NamedApiResource> forms,
    NamedApiResource? species,
  }) = _PokemonDetailsModel;

  factory PokemonDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonDetailsModelFromJson(json);

  PokemonDetails toEntity() {
    return PokemonDetails(
      id: id,
      name: name,
      height: height,
      weight: weight,
      baseExperience: baseExperience ?? 0,
      types: types.map((t) => t.type.name).toList(),
      abilities: abilities
          .map(
            (a) => PokemonAbilityInfo(
              name: a.ability.name,
              isHidden: a.isHidden,
              url: a.ability.url,
            ),
          )
          .toList(),
      stats: stats
          .map(
            (s) => PokemonStat(name: s.stat.name, value: s.baseStat),
          )
          .toList(),
      moves: moves.map((m) {
        final detail = m.versionGroupDetails.isNotEmpty
            ? m.versionGroupDetails.first
            : null;
        return PokemonMoveInfo(
          name: m.move.name,
          url: m.move.url,
          learnMethod: detail?.moveLearnMethod.name,
          levelLearnedAt: detail?.levelLearnedAt,
        );
      }).toList(),
      sprites: sprites.toEntity(),
      forms: forms
          .map(
            (f) => PokemonFormRef(
              name: f.name,
              url: f.url,
            ),
          )
          .toList(),
      speciesUrl: species?.url,
    );
  }

  Pokemon toPokemon() {
    final official = sprites.other?.officialArtwork?.frontDefault;
    final shiny = sprites.other?.officialArtwork?.frontShiny;
    return Pokemon(
      id: id,
      name: name,
      imageUrl: official ??
          sprites.frontDefault ??
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png',
      shinyImageUrl: shiny ?? sprites.frontShiny,
      types: types.map((t) => t.type.name).toList(),
    );
  }
}

@freezed
class PokemonTypeSlotModel with _$PokemonTypeSlotModel {
  const factory PokemonTypeSlotModel({
    required int slot,
    required NamedApiResource type,
  }) = _PokemonTypeSlotModel;

  factory PokemonTypeSlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeSlotModelFromJson(json);
}

@freezed
class PokemonAbilitySlotModel with _$PokemonAbilitySlotModel {
  const factory PokemonAbilitySlotModel({
    required NamedApiResource ability,
    @JsonKey(name: 'is_hidden') required bool isHidden,
    required int slot,
  }) = _PokemonAbilitySlotModel;

  factory PokemonAbilitySlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonAbilitySlotModelFromJson(json);
}

@freezed
class PokemonStatSlotModel with _$PokemonStatSlotModel {
  const factory PokemonStatSlotModel({
    @JsonKey(name: 'base_stat') required int baseStat,
    required int effort,
    required NamedApiResource stat,
  }) = _PokemonStatSlotModel;

  factory PokemonStatSlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatSlotModelFromJson(json);
}

@freezed
class PokemonMoveSlotModel with _$PokemonMoveSlotModel {
  const factory PokemonMoveSlotModel({
    required NamedApiResource move,
    @JsonKey(name: 'version_group_details')
    @Default([])
    List<PokemonMoveVersionModel> versionGroupDetails,
  }) = _PokemonMoveSlotModel;

  factory PokemonMoveSlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonMoveSlotModelFromJson(json);
}

@freezed
class PokemonMoveVersionModel with _$PokemonMoveVersionModel {
  const factory PokemonMoveVersionModel({
    @JsonKey(name: 'level_learned_at') required int levelLearnedAt,
    @JsonKey(name: 'move_learn_method')
    required NamedApiResource moveLearnMethod,
    @JsonKey(name: 'version_group') required NamedApiResource versionGroup,
  }) = _PokemonMoveVersionModel;

  factory PokemonMoveVersionModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonMoveVersionModelFromJson(json);
}

@freezed
class PokemonSpritesModel with _$PokemonSpritesModel {
  const PokemonSpritesModel._();

  const factory PokemonSpritesModel({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'back_default') String? backDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
    @JsonKey(name: 'back_shiny') String? backShiny,
    @JsonKey(name: 'front_female') String? frontFemale,
    @JsonKey(name: 'back_female') String? backFemale,
    @JsonKey(name: 'front_shiny_female') String? frontShinyFemale,
    @JsonKey(name: 'back_shiny_female') String? backShinyFemale,
    PokemonOtherSpritesModel? other,
  }) = _PokemonSpritesModel;

  factory PokemonSpritesModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonSpritesModelFromJson(json);

  PokemonSprites toEntity() => PokemonSprites(
        frontDefault: frontDefault,
        backDefault: backDefault,
        frontShiny: frontShiny,
        backShiny: backShiny,
        frontFemale: frontFemale,
        backFemale: backFemale,
        frontShinyFemale: frontShinyFemale,
        backShinyFemale: backShinyFemale,
        officialArtwork: other?.officialArtwork?.frontDefault,
        officialArtworkShiny: other?.officialArtwork?.frontShiny,
      );
}

@freezed
class PokemonOtherSpritesModel with _$PokemonOtherSpritesModel {
  const factory PokemonOtherSpritesModel({
    @JsonKey(name: 'official-artwork') OfficialArtworkModel? officialArtwork,
  }) = _PokemonOtherSpritesModel;

  factory PokemonOtherSpritesModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonOtherSpritesModelFromJson(json);
}

@freezed
class OfficialArtworkModel with _$OfficialArtworkModel {
  const factory OfficialArtworkModel({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
  }) = _OfficialArtworkModel;

  factory OfficialArtworkModel.fromJson(Map<String, dynamic> json) =>
      _$OfficialArtworkModelFromJson(json);
}
