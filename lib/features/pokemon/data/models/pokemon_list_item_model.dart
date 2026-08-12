import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_list_item_model.freezed.dart';
part 'pokemon_list_item_model.g.dart';

@freezed
class NamedApiResource with _$NamedApiResource {
  const factory NamedApiResource({
    required String name,
    required String url,
  }) = _NamedApiResource;

  factory NamedApiResource.fromJson(Map<String, dynamic> json) =>
      _$NamedApiResourceFromJson(json);
}

@freezed
class PokemonListResponseModel with _$PokemonListResponseModel {
  const factory PokemonListResponseModel({
    required int count,
    String? next,
    String? previous,
    required List<NamedApiResource> results,
  }) = _PokemonListResponseModel;

  factory PokemonListResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonListResponseModelFromJson(json);
}

@freezed
class PokemonListItemModel with _$PokemonListItemModel {
  const factory PokemonListItemModel({
    required int id,
    required String name,
    required String imageUrl,
    required List<String> types,
    String? shinyImageUrl,
  }) = _PokemonListItemModel;

  factory PokemonListItemModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonListItemModelFromJson(json);
}
