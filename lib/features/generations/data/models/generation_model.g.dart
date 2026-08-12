// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GenerationModelImpl _$$GenerationModelImplFromJson(
  Map<String, dynamic> json,
) => _$GenerationModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  mainRegion: json['main_region'] == null
      ? null
      : NamedApiResource.fromJson(json['main_region'] as Map<String, dynamic>),
  pokemonSpecies:
      (json['pokemon_species'] as List<dynamic>?)
          ?.map((e) => NamedApiResource.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$GenerationModelImplToJson(
  _$GenerationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'main_region': instance.mainRegion,
  'pokemon_species': instance.pokemonSpecies,
};
