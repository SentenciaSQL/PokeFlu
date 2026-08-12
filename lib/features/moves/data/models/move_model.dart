import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../pokemon/data/models/pokemon_list_item_model.dart';

part 'move_model.freezed.dart';
part 'move_model.g.dart';

class MoveDetails extends Equatable {
  const MoveDetails({
    required this.id,
    required this.name,
    required this.type,
    required this.damageClass,
    this.power,
    this.accuracy,
    this.pp,
    this.effect,
    this.learnMethod,
    this.learnedLevel,
  });

  final int id;
  final String name;
  final String type;
  final String damageClass;
  final int? power;
  final int? accuracy;
  final int? pp;
  final String? effect;
  final String? learnMethod;
  final int? learnedLevel;

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        damageClass,
        power,
        accuracy,
        pp,
        effect,
        learnMethod,
        learnedLevel,
      ];
}

typedef PokemonMove = MoveDetails;

@freezed
class MoveModel with _$MoveModel {
  const MoveModel._();

  const factory MoveModel({
    required int id,
    required String name,
    int? accuracy,
    int? power,
    int? pp,
    required NamedApiResource type,
    @JsonKey(name: 'damage_class') required NamedApiResource damageClass,
    @JsonKey(name: 'effect_entries')
    @Default([])
    List<MoveEffectEntryModel> effectEntries,
  }) = _MoveModel;

  factory MoveModel.fromJson(Map<String, dynamic> json) =>
      _$MoveModelFromJson(json);

  MoveDetails toEntity({String? learnMethod, int? learnedLevel}) {
    final effect = effectEntries
        .where((e) => e.language.name == 'en')
        .map((e) => e.shortEffect ?? e.effect)
        .whereType<String>()
        .toList();

    return MoveDetails(
      id: id,
      name: name,
      type: type.name,
      damageClass: damageClass.name,
      power: power,
      accuracy: accuracy,
      pp: pp,
      effect: effect.isNotEmpty ? effect.first : null,
      learnMethod: learnMethod,
      learnedLevel: learnedLevel,
    );
  }
}

@freezed
class MoveEffectEntryModel with _$MoveEffectEntryModel {
  const factory MoveEffectEntryModel({
    required String effect,
    @JsonKey(name: 'short_effect') String? shortEffect,
    required NamedApiResource language,
  }) = _MoveEffectEntryModel;

  factory MoveEffectEntryModel.fromJson(Map<String, dynamic> json) =>
      _$MoveEffectEntryModelFromJson(json);
}

@freezed
class MoveListResponseModel with _$MoveListResponseModel {
  const factory MoveListResponseModel({
    required int count,
    String? next,
    required List<NamedApiResource> results,
  }) = _MoveListResponseModel;

  factory MoveListResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MoveListResponseModelFromJson(json);
}
