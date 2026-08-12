// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AbilityModelImpl _$$AbilityModelImplFromJson(Map<String, dynamic> json) =>
    _$AbilityModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      effectEntries:
          (json['effect_entries'] as List<dynamic>?)
              ?.map((e) => EffectEntryModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      flavorTextEntries:
          (json['flavor_text_entries'] as List<dynamic>?)
              ?.map(
                (e) => AbilityFlavorModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$AbilityModelImplToJson(_$AbilityModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'effect_entries': instance.effectEntries,
      'flavor_text_entries': instance.flavorTextEntries,
    };

_$EffectEntryModelImpl _$$EffectEntryModelImplFromJson(
  Map<String, dynamic> json,
) => _$EffectEntryModelImpl(
  effect: json['effect'] as String,
  shortEffect: json['short_effect'] as String?,
  language: NamedApiResource.fromJson(json['language'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$EffectEntryModelImplToJson(
  _$EffectEntryModelImpl instance,
) => <String, dynamic>{
  'effect': instance.effect,
  'short_effect': instance.shortEffect,
  'language': instance.language,
};

_$AbilityFlavorModelImpl _$$AbilityFlavorModelImplFromJson(
  Map<String, dynamic> json,
) => _$AbilityFlavorModelImpl(
  flavorText: json['flavor_text'] as String,
  language: NamedApiResource.fromJson(json['language'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$AbilityFlavorModelImplToJson(
  _$AbilityFlavorModelImpl instance,
) => <String, dynamic>{
  'flavor_text': instance.flavorText,
  'language': instance.language,
};
