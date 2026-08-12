// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PokemonDetailsModelImpl _$$PokemonDetailsModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonDetailsModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  height: (json['height'] as num).toInt(),
  weight: (json['weight'] as num).toInt(),
  baseExperience: (json['base_experience'] as num?)?.toInt(),
  types: (json['types'] as List<dynamic>)
      .map((e) => PokemonTypeSlotModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  abilities: (json['abilities'] as List<dynamic>)
      .map((e) => PokemonAbilitySlotModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  stats: (json['stats'] as List<dynamic>)
      .map((e) => PokemonStatSlotModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  moves: (json['moves'] as List<dynamic>)
      .map((e) => PokemonMoveSlotModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  sprites: PokemonSpritesModel.fromJson(
    json['sprites'] as Map<String, dynamic>,
  ),
  forms:
      (json['forms'] as List<dynamic>?)
          ?.map((e) => NamedApiResource.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  species: json['species'] == null
      ? null
      : NamedApiResource.fromJson(json['species'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$PokemonDetailsModelImplToJson(
  _$PokemonDetailsModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'height': instance.height,
  'weight': instance.weight,
  'base_experience': instance.baseExperience,
  'types': instance.types,
  'abilities': instance.abilities,
  'stats': instance.stats,
  'moves': instance.moves,
  'sprites': instance.sprites,
  'forms': instance.forms,
  'species': instance.species,
};

_$PokemonTypeSlotModelImpl _$$PokemonTypeSlotModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonTypeSlotModelImpl(
  slot: (json['slot'] as num).toInt(),
  type: NamedApiResource.fromJson(json['type'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$PokemonTypeSlotModelImplToJson(
  _$PokemonTypeSlotModelImpl instance,
) => <String, dynamic>{'slot': instance.slot, 'type': instance.type};

_$PokemonAbilitySlotModelImpl _$$PokemonAbilitySlotModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonAbilitySlotModelImpl(
  ability: NamedApiResource.fromJson(json['ability'] as Map<String, dynamic>),
  isHidden: json['is_hidden'] as bool,
  slot: (json['slot'] as num).toInt(),
);

Map<String, dynamic> _$$PokemonAbilitySlotModelImplToJson(
  _$PokemonAbilitySlotModelImpl instance,
) => <String, dynamic>{
  'ability': instance.ability,
  'is_hidden': instance.isHidden,
  'slot': instance.slot,
};

_$PokemonStatSlotModelImpl _$$PokemonStatSlotModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonStatSlotModelImpl(
  baseStat: (json['base_stat'] as num).toInt(),
  effort: (json['effort'] as num).toInt(),
  stat: NamedApiResource.fromJson(json['stat'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$PokemonStatSlotModelImplToJson(
  _$PokemonStatSlotModelImpl instance,
) => <String, dynamic>{
  'base_stat': instance.baseStat,
  'effort': instance.effort,
  'stat': instance.stat,
};

_$PokemonMoveSlotModelImpl _$$PokemonMoveSlotModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonMoveSlotModelImpl(
  move: NamedApiResource.fromJson(json['move'] as Map<String, dynamic>),
  versionGroupDetails:
      (json['version_group_details'] as List<dynamic>?)
          ?.map(
            (e) => PokemonMoveVersionModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$$PokemonMoveSlotModelImplToJson(
  _$PokemonMoveSlotModelImpl instance,
) => <String, dynamic>{
  'move': instance.move,
  'version_group_details': instance.versionGroupDetails,
};

_$PokemonMoveVersionModelImpl _$$PokemonMoveVersionModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonMoveVersionModelImpl(
  levelLearnedAt: (json['level_learned_at'] as num).toInt(),
  moveLearnMethod: NamedApiResource.fromJson(
    json['move_learn_method'] as Map<String, dynamic>,
  ),
  versionGroup: NamedApiResource.fromJson(
    json['version_group'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$$PokemonMoveVersionModelImplToJson(
  _$PokemonMoveVersionModelImpl instance,
) => <String, dynamic>{
  'level_learned_at': instance.levelLearnedAt,
  'move_learn_method': instance.moveLearnMethod,
  'version_group': instance.versionGroup,
};

_$PokemonSpritesModelImpl _$$PokemonSpritesModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonSpritesModelImpl(
  frontDefault: json['front_default'] as String?,
  backDefault: json['back_default'] as String?,
  frontShiny: json['front_shiny'] as String?,
  backShiny: json['back_shiny'] as String?,
  frontFemale: json['front_female'] as String?,
  backFemale: json['back_female'] as String?,
  frontShinyFemale: json['front_shiny_female'] as String?,
  backShinyFemale: json['back_shiny_female'] as String?,
  other: json['other'] == null
      ? null
      : PokemonOtherSpritesModel.fromJson(
          json['other'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$PokemonSpritesModelImplToJson(
  _$PokemonSpritesModelImpl instance,
) => <String, dynamic>{
  'front_default': instance.frontDefault,
  'back_default': instance.backDefault,
  'front_shiny': instance.frontShiny,
  'back_shiny': instance.backShiny,
  'front_female': instance.frontFemale,
  'back_female': instance.backFemale,
  'front_shiny_female': instance.frontShinyFemale,
  'back_shiny_female': instance.backShinyFemale,
  'other': instance.other,
};

_$PokemonOtherSpritesModelImpl _$$PokemonOtherSpritesModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonOtherSpritesModelImpl(
  officialArtwork: json['official-artwork'] == null
      ? null
      : OfficialArtworkModel.fromJson(
          json['official-artwork'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$PokemonOtherSpritesModelImplToJson(
  _$PokemonOtherSpritesModelImpl instance,
) => <String, dynamic>{'official-artwork': instance.officialArtwork};

_$OfficialArtworkModelImpl _$$OfficialArtworkModelImplFromJson(
  Map<String, dynamic> json,
) => _$OfficialArtworkModelImpl(
  frontDefault: json['front_default'] as String?,
  frontShiny: json['front_shiny'] as String?,
);

Map<String, dynamic> _$$OfficialArtworkModelImplToJson(
  _$OfficialArtworkModelImpl instance,
) => <String, dynamic>{
  'front_default': instance.frontDefault,
  'front_shiny': instance.frontShiny,
};
