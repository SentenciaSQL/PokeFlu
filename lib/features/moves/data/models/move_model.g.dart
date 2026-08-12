// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'move_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MoveModelImpl _$$MoveModelImplFromJson(Map<String, dynamic> json) =>
    _$MoveModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      accuracy: (json['accuracy'] as num?)?.toInt(),
      power: (json['power'] as num?)?.toInt(),
      pp: (json['pp'] as num?)?.toInt(),
      type: NamedApiResource.fromJson(json['type'] as Map<String, dynamic>),
      damageClass: NamedApiResource.fromJson(
        json['damage_class'] as Map<String, dynamic>,
      ),
      effectEntries:
          (json['effect_entries'] as List<dynamic>?)
              ?.map(
                (e) => MoveEffectEntryModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$MoveModelImplToJson(_$MoveModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'accuracy': instance.accuracy,
      'power': instance.power,
      'pp': instance.pp,
      'type': instance.type,
      'damage_class': instance.damageClass,
      'effect_entries': instance.effectEntries,
    };

_$MoveEffectEntryModelImpl _$$MoveEffectEntryModelImplFromJson(
  Map<String, dynamic> json,
) => _$MoveEffectEntryModelImpl(
  effect: json['effect'] as String,
  shortEffect: json['short_effect'] as String?,
  language: NamedApiResource.fromJson(json['language'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$MoveEffectEntryModelImplToJson(
  _$MoveEffectEntryModelImpl instance,
) => <String, dynamic>{
  'effect': instance.effect,
  'short_effect': instance.shortEffect,
  'language': instance.language,
};

_$MoveListResponseModelImpl _$$MoveListResponseModelImplFromJson(
  Map<String, dynamic> json,
) => _$MoveListResponseModelImpl(
  count: (json['count'] as num).toInt(),
  next: json['next'] as String?,
  results: (json['results'] as List<dynamic>)
      .map((e) => NamedApiResource.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$MoveListResponseModelImplToJson(
  _$MoveListResponseModelImpl instance,
) => <String, dynamic>{
  'count': instance.count,
  'next': instance.next,
  'results': instance.results,
};
