import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/helpers.dart';
import '../../../pokemon/data/models/pokemon_list_item_model.dart';
import '../../domain/entities/generation.dart';

part 'generation_model.freezed.dart';
part 'generation_model.g.dart';

@freezed
class GenerationModel with _$GenerationModel {
  const GenerationModel._();

  const factory GenerationModel({
    required int id,
    required String name,
    @JsonKey(name: 'main_region') NamedApiResource? mainRegion,
    @JsonKey(name: 'pokemon_species')
    @Default([])
    List<NamedApiResource> pokemonSpecies,
  }) = _GenerationModel;

  factory GenerationModel.fromJson(Map<String, dynamic> json) =>
      _$GenerationModelFromJson(json);

  Generation toEntity() => Generation(
        id: id,
        name: name,
        mainRegion: mainRegion?.name,
        pokemonSpecies: pokemonSpecies
            .map(
              (s) => GenerationPokemonRef(
                name: s.name,
                url: s.url,
                id: extractIdFromUrl(s.url) ?? 0,
              ),
            )
            .toList()
          ..sort((a, b) => a.id.compareTo(b.id)),
      );
}
