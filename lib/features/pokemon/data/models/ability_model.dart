import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'pokemon_list_item_model.dart';

part 'ability_model.freezed.dart';
part 'ability_model.g.dart';

class Ability extends Equatable {
  const Ability({
    required this.id,
    required this.name,
    required this.description,
    required this.isHidden,
  });

  final int id;
  final String name;
  final String description;
  final bool isHidden;

  @override
  List<Object?> get props => [id, name, description, isHidden];
}

@freezed
class AbilityModel with _$AbilityModel {
  const AbilityModel._();

  const factory AbilityModel({
    required int id,
    required String name,
    @JsonKey(name: 'effect_entries')
    @Default([])
    List<EffectEntryModel> effectEntries,
    @JsonKey(name: 'flavor_text_entries')
    @Default([])
    List<AbilityFlavorModel> flavorTextEntries,
  }) = _AbilityModel;

  factory AbilityModel.fromJson(Map<String, dynamic> json) =>
      _$AbilityModelFromJson(json);

  Ability toEntity({bool isHidden = false}) {
    final effect = effectEntries
        .where((e) => e.language.name == 'en')
        .map((e) => e.shortEffect ?? e.effect)
        .whereType<String>()
        .toList();
    final flavor = flavorTextEntries
        .where((e) => e.language.name == 'en')
        .map((e) => e.flavorText.replaceAll(RegExp(r'\s+'), ' ').trim())
        .toSet()
        .toList();

    return Ability(
      id: id,
      name: name,
      description: effect.isNotEmpty
          ? effect.first
          : flavor.isNotEmpty
              ? flavor.first
              : 'No description available.',
      isHidden: isHidden,
    );
  }
}

@freezed
class EffectEntryModel with _$EffectEntryModel {
  const factory EffectEntryModel({
    required String effect,
    @JsonKey(name: 'short_effect') String? shortEffect,
    required NamedApiResource language,
  }) = _EffectEntryModel;

  factory EffectEntryModel.fromJson(Map<String, dynamic> json) =>
      _$EffectEntryModelFromJson(json);
}

@freezed
class AbilityFlavorModel with _$AbilityFlavorModel {
  const factory AbilityFlavorModel({
    @JsonKey(name: 'flavor_text') required String flavorText,
    required NamedApiResource language,
  }) = _AbilityFlavorModel;

  factory AbilityFlavorModel.fromJson(Map<String, dynamic> json) =>
      _$AbilityFlavorModelFromJson(json);
}
