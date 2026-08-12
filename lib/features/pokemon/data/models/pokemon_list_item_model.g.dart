// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_list_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NamedApiResourceImpl _$$NamedApiResourceImplFromJson(
  Map<String, dynamic> json,
) => _$NamedApiResourceImpl(
  name: json['name'] as String,
  url: json['url'] as String,
);

Map<String, dynamic> _$$NamedApiResourceImplToJson(
  _$NamedApiResourceImpl instance,
) => <String, dynamic>{'name': instance.name, 'url': instance.url};

_$PokemonListResponseModelImpl _$$PokemonListResponseModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonListResponseModelImpl(
  count: (json['count'] as num).toInt(),
  next: json['next'] as String?,
  previous: json['previous'] as String?,
  results: (json['results'] as List<dynamic>)
      .map((e) => NamedApiResource.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$PokemonListResponseModelImplToJson(
  _$PokemonListResponseModelImpl instance,
) => <String, dynamic>{
  'count': instance.count,
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results,
};

_$PokemonListItemModelImpl _$$PokemonListItemModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonListItemModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  imageUrl: json['imageUrl'] as String,
  types: (json['types'] as List<dynamic>).map((e) => e as String).toList(),
  shinyImageUrl: json['shinyImageUrl'] as String?,
);

Map<String, dynamic> _$$PokemonListItemModelImplToJson(
  _$PokemonListItemModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'imageUrl': instance.imageUrl,
  'types': instance.types,
  'shinyImageUrl': instance.shinyImageUrl,
};
