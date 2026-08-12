import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/helpers.dart';
import '../../domain/entities/evolution_chain.dart';
import 'pokemon_list_item_model.dart';

part 'evolution_chain_model.freezed.dart';
part 'evolution_chain_model.g.dart';

@freezed
class EvolutionChainModel with _$EvolutionChainModel {
  const EvolutionChainModel._();

  const factory EvolutionChainModel({
    required int id,
    required ChainLinkModel chain,
  }) = _EvolutionChainModel;

  factory EvolutionChainModel.fromJson(Map<String, dynamic> json) =>
      _$EvolutionChainModelFromJson(json);

  EvolutionChain toEntity() => EvolutionChain(
        id: id,
        chain: chain.toEntity(),
      );
}

@freezed
class ChainLinkModel with _$ChainLinkModel {
  const ChainLinkModel._();

  const factory ChainLinkModel({
    required NamedApiResource species,
    @JsonKey(name: 'evolves_to') @Default([]) List<ChainLinkModel> evolvesTo,
    @JsonKey(name: 'evolution_details')
    @Default([])
    List<EvolutionDetailModel> evolutionDetails,
  }) = _ChainLinkModel;

  factory ChainLinkModel.fromJson(Map<String, dynamic> json) =>
      _$ChainLinkModelFromJson(json);

  EvolutionStage toEntity() {
    final detail =
        evolutionDetails.isNotEmpty ? evolutionDetails.first : null;
    return EvolutionStage(
      id: extractIdFromUrl(species.url) ?? 0,
      name: species.name,
      requirement: detail?.toRequirement(),
      evolvesTo: evolvesTo.map((e) => e.toEntity()).toList(),
    );
  }
}

@freezed
class EvolutionDetailModel with _$EvolutionDetailModel {
  const EvolutionDetailModel._();

  const factory EvolutionDetailModel({
    @JsonKey(name: 'min_level') int? minLevel,
    NamedApiResource? item,
    @JsonKey(name: 'held_item') NamedApiResource? heldItem,
    @JsonKey(name: 'min_happiness') int? minHappiness,
    @JsonKey(name: 'min_affection') int? minAffection,
    @JsonKey(name: 'min_beauty') int? minBeauty,
    @JsonKey(name: 'time_of_day') String? timeOfDay,
    @JsonKey(name: 'known_move') NamedApiResource? knownMove,
    @JsonKey(name: 'known_move_type') NamedApiResource? knownMoveType,
    NamedApiResource? location,
    int? gender,
    @JsonKey(name: 'needs_overworld_rain') bool? needsOverworldRain,
    @JsonKey(name: 'trade_species') NamedApiResource? tradeSpecies,
    NamedApiResource? trigger,
    @JsonKey(name: 'relative_physical_stats') int? relativePhysicalStats,
  }) = _EvolutionDetailModel;

  factory EvolutionDetailModel.fromJson(Map<String, dynamic> json) =>
      _$EvolutionDetailModelFromJson(json);

  EvolutionRequirement toRequirement() => EvolutionRequirement(
        minLevel: minLevel,
        item: item?.name,
        heldItem: heldItem?.name,
        minHappiness: minHappiness,
        minAffection: minAffection,
        minBeauty: minBeauty,
        timeOfDay: timeOfDay?.isEmpty == true ? null : timeOfDay,
        knownMove: knownMove?.name,
        knownMoveType: knownMoveType?.name,
        location: location?.name,
        gender: gender?.toString(),
        needsOverworldRain: needsOverworldRain,
        tradeSpecies: tradeSpecies?.name,
        trigger: trigger?.name,
        relativePhysicalStats: relativePhysicalStats,
      );
}
