import 'package:equatable/equatable.dart';

class EvolutionRequirement extends Equatable {
  const EvolutionRequirement({
    this.minLevel,
    this.item,
    this.heldItem,
    this.minHappiness,
    this.minAffection,
    this.minBeauty,
    this.timeOfDay,
    this.knownMove,
    this.knownMoveType,
    this.location,
    this.gender,
    this.needsOverworldRain,
    this.tradeSpecies,
    this.trigger,
    this.relativePhysicalStats,
  });

  final int? minLevel;
  final String? item;
  final String? heldItem;
  final int? minHappiness;
  final int? minAffection;
  final int? minBeauty;
  final String? timeOfDay;
  final String? knownMove;
  final String? knownMoveType;
  final String? location;
  final String? gender;
  final bool? needsOverworldRain;
  final String? tradeSpecies;
  final String? trigger;
  final int? relativePhysicalStats;

  String get displayText {
    final parts = <String>[];
    if (minLevel != null) parts.add('Level $minLevel');
    if (item != null) parts.add(_pretty(item!));
    if (heldItem != null) parts.add('Hold ${_pretty(heldItem!)}');
    if (minHappiness != null) parts.add('Friendship');
    if (minAffection != null) parts.add('Affection');
    if (timeOfDay != null) parts.add(_pretty(timeOfDay!));
    if (knownMove != null) parts.add('Know ${_pretty(knownMove!)}');
    if (knownMoveType != null) parts.add('${_pretty(knownMoveType!)} move');
    if (location != null) parts.add('At ${_pretty(location!)}');
    if (gender != null) {
      parts.add(gender == '1' ? 'Female' : gender == '2' ? 'Male' : 'Gender $gender');
    }
    if (needsOverworldRain == true) parts.add('Rain');
    if (tradeSpecies != null) parts.add('Trade for ${_pretty(tradeSpecies!)}');
    if (trigger == 'trade' && tradeSpecies == null && item == null) {
      parts.add('Trade');
    }
    if (parts.isEmpty && trigger != null) parts.add(_pretty(trigger!));
    if (parts.isEmpty) parts.add('Special condition');
    return parts.join(' · ');
  }

  static String _pretty(String value) => value
      .split('-')
      .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');

  @override
  List<Object?> get props => [
        minLevel,
        item,
        heldItem,
        minHappiness,
        minAffection,
        minBeauty,
        timeOfDay,
        knownMove,
        knownMoveType,
        location,
        gender,
        needsOverworldRain,
        tradeSpecies,
        trigger,
        relativePhysicalStats,
      ];
}

class EvolutionStage extends Equatable {
  const EvolutionStage({
    required this.id,
    required this.name,
    required this.evolvesTo,
    this.requirement,
  });

  final int id;
  final String name;
  final EvolutionRequirement? requirement;
  final List<EvolutionStage> evolvesTo;

  @override
  List<Object?> get props => [id, name, requirement, evolvesTo];
}

class EvolutionChain extends Equatable {
  const EvolutionChain({
    required this.id,
    required this.chain,
  });

  final int id;
  final EvolutionStage chain;

  @override
  List<Object?> get props => [id, chain];
}
