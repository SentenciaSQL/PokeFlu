// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_species_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PokemonSpeciesModelImpl _$$PokemonSpeciesModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonSpeciesModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  isLegendary: json['is_legendary'] as bool,
  isMythical: json['is_mythical'] as bool,
  captureRate: (json['capture_rate'] as num).toInt(),
  baseHappiness: (json['base_happiness'] as num?)?.toInt(),
  genderRate: (json['gender_rate'] as num).toInt(),
  generation: json['generation'] == null
      ? null
      : NamedApiResource.fromJson(json['generation'] as Map<String, dynamic>),
  habitat: json['habitat'] == null
      ? null
      : NamedApiResource.fromJson(json['habitat'] as Map<String, dynamic>),
  growthRate: json['growth_rate'] == null
      ? null
      : NamedApiResource.fromJson(json['growth_rate'] as Map<String, dynamic>),
  eggGroups:
      (json['egg_groups'] as List<dynamic>?)
          ?.map((e) => NamedApiResource.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  flavorTextEntries:
      (json['flavor_text_entries'] as List<dynamic>?)
          ?.map((e) => FlavorTextEntryModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  evolutionChain: json['evolution_chain'] == null
      ? null
      : EvolutionChainRefModel.fromJson(
          json['evolution_chain'] as Map<String, dynamic>,
        ),
  varieties:
      (json['varieties'] as List<dynamic>?)
          ?.map((e) => VarietyModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$PokemonSpeciesModelImplToJson(
  _$PokemonSpeciesModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'is_legendary': instance.isLegendary,
  'is_mythical': instance.isMythical,
  'capture_rate': instance.captureRate,
  'base_happiness': instance.baseHappiness,
  'gender_rate': instance.genderRate,
  'generation': instance.generation,
  'habitat': instance.habitat,
  'growth_rate': instance.growthRate,
  'egg_groups': instance.eggGroups,
  'flavor_text_entries': instance.flavorTextEntries,
  'evolution_chain': instance.evolutionChain,
  'varieties': instance.varieties,
};

_$FlavorTextEntryModelImpl _$$FlavorTextEntryModelImplFromJson(
  Map<String, dynamic> json,
) => _$FlavorTextEntryModelImpl(
  flavorText: json['flavor_text'] as String,
  language: NamedApiResource.fromJson(json['language'] as Map<String, dynamic>),
  version: NamedApiResource.fromJson(json['version'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$FlavorTextEntryModelImplToJson(
  _$FlavorTextEntryModelImpl instance,
) => <String, dynamic>{
  'flavor_text': instance.flavorText,
  'language': instance.language,
  'version': instance.version,
};

_$EvolutionChainRefModelImpl _$$EvolutionChainRefModelImplFromJson(
  Map<String, dynamic> json,
) => _$EvolutionChainRefModelImpl(url: json['url'] as String);

Map<String, dynamic> _$$EvolutionChainRefModelImplToJson(
  _$EvolutionChainRefModelImpl instance,
) => <String, dynamic>{'url': instance.url};

_$VarietyModelImpl _$$VarietyModelImplFromJson(Map<String, dynamic> json) =>
    _$VarietyModelImpl(
      isDefault: json['is_default'] as bool,
      pokemon: NamedApiResource.fromJson(
        json['pokemon'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$$VarietyModelImplToJson(_$VarietyModelImpl instance) =>
    <String, dynamic>{
      'is_default': instance.isDefault,
      'pokemon': instance.pokemon,
    };
