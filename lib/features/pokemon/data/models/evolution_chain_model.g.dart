// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evolution_chain_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EvolutionChainModelImpl _$$EvolutionChainModelImplFromJson(
  Map<String, dynamic> json,
) => _$EvolutionChainModelImpl(
  id: (json['id'] as num).toInt(),
  chain: ChainLinkModel.fromJson(json['chain'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$EvolutionChainModelImplToJson(
  _$EvolutionChainModelImpl instance,
) => <String, dynamic>{'id': instance.id, 'chain': instance.chain};

_$ChainLinkModelImpl _$$ChainLinkModelImplFromJson(
  Map<String, dynamic> json,
) => _$ChainLinkModelImpl(
  species: NamedApiResource.fromJson(json['species'] as Map<String, dynamic>),
  evolvesTo:
      (json['evolves_to'] as List<dynamic>?)
          ?.map((e) => ChainLinkModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  evolutionDetails:
      (json['evolution_details'] as List<dynamic>?)
          ?.map((e) => EvolutionDetailModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ChainLinkModelImplToJson(
  _$ChainLinkModelImpl instance,
) => <String, dynamic>{
  'species': instance.species,
  'evolves_to': instance.evolvesTo,
  'evolution_details': instance.evolutionDetails,
};

_$EvolutionDetailModelImpl _$$EvolutionDetailModelImplFromJson(
  Map<String, dynamic> json,
) => _$EvolutionDetailModelImpl(
  minLevel: (json['min_level'] as num?)?.toInt(),
  item: json['item'] == null
      ? null
      : NamedApiResource.fromJson(json['item'] as Map<String, dynamic>),
  heldItem: json['held_item'] == null
      ? null
      : NamedApiResource.fromJson(json['held_item'] as Map<String, dynamic>),
  minHappiness: (json['min_happiness'] as num?)?.toInt(),
  minAffection: (json['min_affection'] as num?)?.toInt(),
  minBeauty: (json['min_beauty'] as num?)?.toInt(),
  timeOfDay: json['time_of_day'] as String?,
  knownMove: json['known_move'] == null
      ? null
      : NamedApiResource.fromJson(json['known_move'] as Map<String, dynamic>),
  knownMoveType: json['known_move_type'] == null
      ? null
      : NamedApiResource.fromJson(
          json['known_move_type'] as Map<String, dynamic>,
        ),
  location: json['location'] == null
      ? null
      : NamedApiResource.fromJson(json['location'] as Map<String, dynamic>),
  gender: (json['gender'] as num?)?.toInt(),
  needsOverworldRain: json['needs_overworld_rain'] as bool?,
  tradeSpecies: json['trade_species'] == null
      ? null
      : NamedApiResource.fromJson(
          json['trade_species'] as Map<String, dynamic>,
        ),
  trigger: json['trigger'] == null
      ? null
      : NamedApiResource.fromJson(json['trigger'] as Map<String, dynamic>),
  relativePhysicalStats: (json['relative_physical_stats'] as num?)?.toInt(),
);

Map<String, dynamic> _$$EvolutionDetailModelImplToJson(
  _$EvolutionDetailModelImpl instance,
) => <String, dynamic>{
  'min_level': instance.minLevel,
  'item': instance.item,
  'held_item': instance.heldItem,
  'min_happiness': instance.minHappiness,
  'min_affection': instance.minAffection,
  'min_beauty': instance.minBeauty,
  'time_of_day': instance.timeOfDay,
  'known_move': instance.knownMove,
  'known_move_type': instance.knownMoveType,
  'location': instance.location,
  'gender': instance.gender,
  'needs_overworld_rain': instance.needsOverworldRain,
  'trade_species': instance.tradeSpecies,
  'trigger': instance.trigger,
  'relative_physical_stats': instance.relativePhysicalStats,
};
