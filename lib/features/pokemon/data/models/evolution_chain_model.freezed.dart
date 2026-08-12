// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evolution_chain_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EvolutionChainModel _$EvolutionChainModelFromJson(Map<String, dynamic> json) {
  return _EvolutionChainModel.fromJson(json);
}

/// @nodoc
mixin _$EvolutionChainModel {
  int get id => throw _privateConstructorUsedError;
  ChainLinkModel get chain => throw _privateConstructorUsedError;

  /// Serializes this EvolutionChainModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EvolutionChainModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EvolutionChainModelCopyWith<EvolutionChainModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EvolutionChainModelCopyWith<$Res> {
  factory $EvolutionChainModelCopyWith(
    EvolutionChainModel value,
    $Res Function(EvolutionChainModel) then,
  ) = _$EvolutionChainModelCopyWithImpl<$Res, EvolutionChainModel>;
  @useResult
  $Res call({int id, ChainLinkModel chain});

  $ChainLinkModelCopyWith<$Res> get chain;
}

/// @nodoc
class _$EvolutionChainModelCopyWithImpl<$Res, $Val extends EvolutionChainModel>
    implements $EvolutionChainModelCopyWith<$Res> {
  _$EvolutionChainModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EvolutionChainModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? chain = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            chain: null == chain
                ? _value.chain
                : chain // ignore: cast_nullable_to_non_nullable
                      as ChainLinkModel,
          )
          as $Val,
    );
  }

  /// Create a copy of EvolutionChainModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChainLinkModelCopyWith<$Res> get chain {
    return $ChainLinkModelCopyWith<$Res>(_value.chain, (value) {
      return _then(_value.copyWith(chain: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EvolutionChainModelImplCopyWith<$Res>
    implements $EvolutionChainModelCopyWith<$Res> {
  factory _$$EvolutionChainModelImplCopyWith(
    _$EvolutionChainModelImpl value,
    $Res Function(_$EvolutionChainModelImpl) then,
  ) = __$$EvolutionChainModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, ChainLinkModel chain});

  @override
  $ChainLinkModelCopyWith<$Res> get chain;
}

/// @nodoc
class __$$EvolutionChainModelImplCopyWithImpl<$Res>
    extends _$EvolutionChainModelCopyWithImpl<$Res, _$EvolutionChainModelImpl>
    implements _$$EvolutionChainModelImplCopyWith<$Res> {
  __$$EvolutionChainModelImplCopyWithImpl(
    _$EvolutionChainModelImpl _value,
    $Res Function(_$EvolutionChainModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EvolutionChainModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? chain = null}) {
    return _then(
      _$EvolutionChainModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        chain: null == chain
            ? _value.chain
            : chain // ignore: cast_nullable_to_non_nullable
                  as ChainLinkModel,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EvolutionChainModelImpl extends _EvolutionChainModel {
  const _$EvolutionChainModelImpl({required this.id, required this.chain})
    : super._();

  factory _$EvolutionChainModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EvolutionChainModelImplFromJson(json);

  @override
  final int id;
  @override
  final ChainLinkModel chain;

  @override
  String toString() {
    return 'EvolutionChainModel(id: $id, chain: $chain)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EvolutionChainModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.chain, chain) || other.chain == chain));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, chain);

  /// Create a copy of EvolutionChainModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EvolutionChainModelImplCopyWith<_$EvolutionChainModelImpl> get copyWith =>
      __$$EvolutionChainModelImplCopyWithImpl<_$EvolutionChainModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EvolutionChainModelImplToJson(this);
  }
}

abstract class _EvolutionChainModel extends EvolutionChainModel {
  const factory _EvolutionChainModel({
    required final int id,
    required final ChainLinkModel chain,
  }) = _$EvolutionChainModelImpl;
  const _EvolutionChainModel._() : super._();

  factory _EvolutionChainModel.fromJson(Map<String, dynamic> json) =
      _$EvolutionChainModelImpl.fromJson;

  @override
  int get id;
  @override
  ChainLinkModel get chain;

  /// Create a copy of EvolutionChainModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EvolutionChainModelImplCopyWith<_$EvolutionChainModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChainLinkModel _$ChainLinkModelFromJson(Map<String, dynamic> json) {
  return _ChainLinkModel.fromJson(json);
}

/// @nodoc
mixin _$ChainLinkModel {
  NamedApiResource get species => throw _privateConstructorUsedError;
  @JsonKey(name: 'evolves_to')
  List<ChainLinkModel> get evolvesTo => throw _privateConstructorUsedError;
  @JsonKey(name: 'evolution_details')
  List<EvolutionDetailModel> get evolutionDetails =>
      throw _privateConstructorUsedError;

  /// Serializes this ChainLinkModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChainLinkModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChainLinkModelCopyWith<ChainLinkModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChainLinkModelCopyWith<$Res> {
  factory $ChainLinkModelCopyWith(
    ChainLinkModel value,
    $Res Function(ChainLinkModel) then,
  ) = _$ChainLinkModelCopyWithImpl<$Res, ChainLinkModel>;
  @useResult
  $Res call({
    NamedApiResource species,
    @JsonKey(name: 'evolves_to') List<ChainLinkModel> evolvesTo,
    @JsonKey(name: 'evolution_details')
    List<EvolutionDetailModel> evolutionDetails,
  });

  $NamedApiResourceCopyWith<$Res> get species;
}

/// @nodoc
class _$ChainLinkModelCopyWithImpl<$Res, $Val extends ChainLinkModel>
    implements $ChainLinkModelCopyWith<$Res> {
  _$ChainLinkModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChainLinkModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? species = null,
    Object? evolvesTo = null,
    Object? evolutionDetails = null,
  }) {
    return _then(
      _value.copyWith(
            species: null == species
                ? _value.species
                : species // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
            evolvesTo: null == evolvesTo
                ? _value.evolvesTo
                : evolvesTo // ignore: cast_nullable_to_non_nullable
                      as List<ChainLinkModel>,
            evolutionDetails: null == evolutionDetails
                ? _value.evolutionDetails
                : evolutionDetails // ignore: cast_nullable_to_non_nullable
                      as List<EvolutionDetailModel>,
          )
          as $Val,
    );
  }

  /// Create a copy of ChainLinkModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get species {
    return $NamedApiResourceCopyWith<$Res>(_value.species, (value) {
      return _then(_value.copyWith(species: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ChainLinkModelImplCopyWith<$Res>
    implements $ChainLinkModelCopyWith<$Res> {
  factory _$$ChainLinkModelImplCopyWith(
    _$ChainLinkModelImpl value,
    $Res Function(_$ChainLinkModelImpl) then,
  ) = __$$ChainLinkModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    NamedApiResource species,
    @JsonKey(name: 'evolves_to') List<ChainLinkModel> evolvesTo,
    @JsonKey(name: 'evolution_details')
    List<EvolutionDetailModel> evolutionDetails,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get species;
}

/// @nodoc
class __$$ChainLinkModelImplCopyWithImpl<$Res>
    extends _$ChainLinkModelCopyWithImpl<$Res, _$ChainLinkModelImpl>
    implements _$$ChainLinkModelImplCopyWith<$Res> {
  __$$ChainLinkModelImplCopyWithImpl(
    _$ChainLinkModelImpl _value,
    $Res Function(_$ChainLinkModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChainLinkModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? species = null,
    Object? evolvesTo = null,
    Object? evolutionDetails = null,
  }) {
    return _then(
      _$ChainLinkModelImpl(
        species: null == species
            ? _value.species
            : species // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
        evolvesTo: null == evolvesTo
            ? _value._evolvesTo
            : evolvesTo // ignore: cast_nullable_to_non_nullable
                  as List<ChainLinkModel>,
        evolutionDetails: null == evolutionDetails
            ? _value._evolutionDetails
            : evolutionDetails // ignore: cast_nullable_to_non_nullable
                  as List<EvolutionDetailModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChainLinkModelImpl extends _ChainLinkModel {
  const _$ChainLinkModelImpl({
    required this.species,
    @JsonKey(name: 'evolves_to')
    final List<ChainLinkModel> evolvesTo = const [],
    @JsonKey(name: 'evolution_details')
    final List<EvolutionDetailModel> evolutionDetails = const [],
  }) : _evolvesTo = evolvesTo,
       _evolutionDetails = evolutionDetails,
       super._();

  factory _$ChainLinkModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChainLinkModelImplFromJson(json);

  @override
  final NamedApiResource species;
  final List<ChainLinkModel> _evolvesTo;
  @override
  @JsonKey(name: 'evolves_to')
  List<ChainLinkModel> get evolvesTo {
    if (_evolvesTo is EqualUnmodifiableListView) return _evolvesTo;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_evolvesTo);
  }

  final List<EvolutionDetailModel> _evolutionDetails;
  @override
  @JsonKey(name: 'evolution_details')
  List<EvolutionDetailModel> get evolutionDetails {
    if (_evolutionDetails is EqualUnmodifiableListView)
      return _evolutionDetails;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_evolutionDetails);
  }

  @override
  String toString() {
    return 'ChainLinkModel(species: $species, evolvesTo: $evolvesTo, evolutionDetails: $evolutionDetails)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChainLinkModelImpl &&
            (identical(other.species, species) || other.species == species) &&
            const DeepCollectionEquality().equals(
              other._evolvesTo,
              _evolvesTo,
            ) &&
            const DeepCollectionEquality().equals(
              other._evolutionDetails,
              _evolutionDetails,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    species,
    const DeepCollectionEquality().hash(_evolvesTo),
    const DeepCollectionEquality().hash(_evolutionDetails),
  );

  /// Create a copy of ChainLinkModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChainLinkModelImplCopyWith<_$ChainLinkModelImpl> get copyWith =>
      __$$ChainLinkModelImplCopyWithImpl<_$ChainLinkModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChainLinkModelImplToJson(this);
  }
}

abstract class _ChainLinkModel extends ChainLinkModel {
  const factory _ChainLinkModel({
    required final NamedApiResource species,
    @JsonKey(name: 'evolves_to') final List<ChainLinkModel> evolvesTo,
    @JsonKey(name: 'evolution_details')
    final List<EvolutionDetailModel> evolutionDetails,
  }) = _$ChainLinkModelImpl;
  const _ChainLinkModel._() : super._();

  factory _ChainLinkModel.fromJson(Map<String, dynamic> json) =
      _$ChainLinkModelImpl.fromJson;

  @override
  NamedApiResource get species;
  @override
  @JsonKey(name: 'evolves_to')
  List<ChainLinkModel> get evolvesTo;
  @override
  @JsonKey(name: 'evolution_details')
  List<EvolutionDetailModel> get evolutionDetails;

  /// Create a copy of ChainLinkModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChainLinkModelImplCopyWith<_$ChainLinkModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EvolutionDetailModel _$EvolutionDetailModelFromJson(Map<String, dynamic> json) {
  return _EvolutionDetailModel.fromJson(json);
}

/// @nodoc
mixin _$EvolutionDetailModel {
  @JsonKey(name: 'min_level')
  int? get minLevel => throw _privateConstructorUsedError;
  NamedApiResource? get item => throw _privateConstructorUsedError;
  @JsonKey(name: 'held_item')
  NamedApiResource? get heldItem => throw _privateConstructorUsedError;
  @JsonKey(name: 'min_happiness')
  int? get minHappiness => throw _privateConstructorUsedError;
  @JsonKey(name: 'min_affection')
  int? get minAffection => throw _privateConstructorUsedError;
  @JsonKey(name: 'min_beauty')
  int? get minBeauty => throw _privateConstructorUsedError;
  @JsonKey(name: 'time_of_day')
  String? get timeOfDay => throw _privateConstructorUsedError;
  @JsonKey(name: 'known_move')
  NamedApiResource? get knownMove => throw _privateConstructorUsedError;
  @JsonKey(name: 'known_move_type')
  NamedApiResource? get knownMoveType => throw _privateConstructorUsedError;
  NamedApiResource? get location => throw _privateConstructorUsedError;
  int? get gender => throw _privateConstructorUsedError;
  @JsonKey(name: 'needs_overworld_rain')
  bool? get needsOverworldRain => throw _privateConstructorUsedError;
  @JsonKey(name: 'trade_species')
  NamedApiResource? get tradeSpecies => throw _privateConstructorUsedError;
  NamedApiResource? get trigger => throw _privateConstructorUsedError;
  @JsonKey(name: 'relative_physical_stats')
  int? get relativePhysicalStats => throw _privateConstructorUsedError;

  /// Serializes this EvolutionDetailModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EvolutionDetailModelCopyWith<EvolutionDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EvolutionDetailModelCopyWith<$Res> {
  factory $EvolutionDetailModelCopyWith(
    EvolutionDetailModel value,
    $Res Function(EvolutionDetailModel) then,
  ) = _$EvolutionDetailModelCopyWithImpl<$Res, EvolutionDetailModel>;
  @useResult
  $Res call({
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
  });

  $NamedApiResourceCopyWith<$Res>? get item;
  $NamedApiResourceCopyWith<$Res>? get heldItem;
  $NamedApiResourceCopyWith<$Res>? get knownMove;
  $NamedApiResourceCopyWith<$Res>? get knownMoveType;
  $NamedApiResourceCopyWith<$Res>? get location;
  $NamedApiResourceCopyWith<$Res>? get tradeSpecies;
  $NamedApiResourceCopyWith<$Res>? get trigger;
}

/// @nodoc
class _$EvolutionDetailModelCopyWithImpl<
  $Res,
  $Val extends EvolutionDetailModel
>
    implements $EvolutionDetailModelCopyWith<$Res> {
  _$EvolutionDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? minLevel = freezed,
    Object? item = freezed,
    Object? heldItem = freezed,
    Object? minHappiness = freezed,
    Object? minAffection = freezed,
    Object? minBeauty = freezed,
    Object? timeOfDay = freezed,
    Object? knownMove = freezed,
    Object? knownMoveType = freezed,
    Object? location = freezed,
    Object? gender = freezed,
    Object? needsOverworldRain = freezed,
    Object? tradeSpecies = freezed,
    Object? trigger = freezed,
    Object? relativePhysicalStats = freezed,
  }) {
    return _then(
      _value.copyWith(
            minLevel: freezed == minLevel
                ? _value.minLevel
                : minLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            item: freezed == item
                ? _value.item
                : item // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            heldItem: freezed == heldItem
                ? _value.heldItem
                : heldItem // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            minHappiness: freezed == minHappiness
                ? _value.minHappiness
                : minHappiness // ignore: cast_nullable_to_non_nullable
                      as int?,
            minAffection: freezed == minAffection
                ? _value.minAffection
                : minAffection // ignore: cast_nullable_to_non_nullable
                      as int?,
            minBeauty: freezed == minBeauty
                ? _value.minBeauty
                : minBeauty // ignore: cast_nullable_to_non_nullable
                      as int?,
            timeOfDay: freezed == timeOfDay
                ? _value.timeOfDay
                : timeOfDay // ignore: cast_nullable_to_non_nullable
                      as String?,
            knownMove: freezed == knownMove
                ? _value.knownMove
                : knownMove // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            knownMoveType: freezed == knownMoveType
                ? _value.knownMoveType
                : knownMoveType // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            gender: freezed == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as int?,
            needsOverworldRain: freezed == needsOverworldRain
                ? _value.needsOverworldRain
                : needsOverworldRain // ignore: cast_nullable_to_non_nullable
                      as bool?,
            tradeSpecies: freezed == tradeSpecies
                ? _value.tradeSpecies
                : tradeSpecies // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            trigger: freezed == trigger
                ? _value.trigger
                : trigger // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            relativePhysicalStats: freezed == relativePhysicalStats
                ? _value.relativePhysicalStats
                : relativePhysicalStats // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get item {
    if (_value.item == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.item!, (value) {
      return _then(_value.copyWith(item: value) as $Val);
    });
  }

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get heldItem {
    if (_value.heldItem == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.heldItem!, (value) {
      return _then(_value.copyWith(heldItem: value) as $Val);
    });
  }

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get knownMove {
    if (_value.knownMove == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.knownMove!, (value) {
      return _then(_value.copyWith(knownMove: value) as $Val);
    });
  }

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get knownMoveType {
    if (_value.knownMoveType == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.knownMoveType!, (value) {
      return _then(_value.copyWith(knownMoveType: value) as $Val);
    });
  }

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get tradeSpecies {
    if (_value.tradeSpecies == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.tradeSpecies!, (value) {
      return _then(_value.copyWith(tradeSpecies: value) as $Val);
    });
  }

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get trigger {
    if (_value.trigger == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.trigger!, (value) {
      return _then(_value.copyWith(trigger: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EvolutionDetailModelImplCopyWith<$Res>
    implements $EvolutionDetailModelCopyWith<$Res> {
  factory _$$EvolutionDetailModelImplCopyWith(
    _$EvolutionDetailModelImpl value,
    $Res Function(_$EvolutionDetailModelImpl) then,
  ) = __$$EvolutionDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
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
  });

  @override
  $NamedApiResourceCopyWith<$Res>? get item;
  @override
  $NamedApiResourceCopyWith<$Res>? get heldItem;
  @override
  $NamedApiResourceCopyWith<$Res>? get knownMove;
  @override
  $NamedApiResourceCopyWith<$Res>? get knownMoveType;
  @override
  $NamedApiResourceCopyWith<$Res>? get location;
  @override
  $NamedApiResourceCopyWith<$Res>? get tradeSpecies;
  @override
  $NamedApiResourceCopyWith<$Res>? get trigger;
}

/// @nodoc
class __$$EvolutionDetailModelImplCopyWithImpl<$Res>
    extends _$EvolutionDetailModelCopyWithImpl<$Res, _$EvolutionDetailModelImpl>
    implements _$$EvolutionDetailModelImplCopyWith<$Res> {
  __$$EvolutionDetailModelImplCopyWithImpl(
    _$EvolutionDetailModelImpl _value,
    $Res Function(_$EvolutionDetailModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? minLevel = freezed,
    Object? item = freezed,
    Object? heldItem = freezed,
    Object? minHappiness = freezed,
    Object? minAffection = freezed,
    Object? minBeauty = freezed,
    Object? timeOfDay = freezed,
    Object? knownMove = freezed,
    Object? knownMoveType = freezed,
    Object? location = freezed,
    Object? gender = freezed,
    Object? needsOverworldRain = freezed,
    Object? tradeSpecies = freezed,
    Object? trigger = freezed,
    Object? relativePhysicalStats = freezed,
  }) {
    return _then(
      _$EvolutionDetailModelImpl(
        minLevel: freezed == minLevel
            ? _value.minLevel
            : minLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        item: freezed == item
            ? _value.item
            : item // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        heldItem: freezed == heldItem
            ? _value.heldItem
            : heldItem // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        minHappiness: freezed == minHappiness
            ? _value.minHappiness
            : minHappiness // ignore: cast_nullable_to_non_nullable
                  as int?,
        minAffection: freezed == minAffection
            ? _value.minAffection
            : minAffection // ignore: cast_nullable_to_non_nullable
                  as int?,
        minBeauty: freezed == minBeauty
            ? _value.minBeauty
            : minBeauty // ignore: cast_nullable_to_non_nullable
                  as int?,
        timeOfDay: freezed == timeOfDay
            ? _value.timeOfDay
            : timeOfDay // ignore: cast_nullable_to_non_nullable
                  as String?,
        knownMove: freezed == knownMove
            ? _value.knownMove
            : knownMove // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        knownMoveType: freezed == knownMoveType
            ? _value.knownMoveType
            : knownMoveType // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        gender: freezed == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as int?,
        needsOverworldRain: freezed == needsOverworldRain
            ? _value.needsOverworldRain
            : needsOverworldRain // ignore: cast_nullable_to_non_nullable
                  as bool?,
        tradeSpecies: freezed == tradeSpecies
            ? _value.tradeSpecies
            : tradeSpecies // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        trigger: freezed == trigger
            ? _value.trigger
            : trigger // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        relativePhysicalStats: freezed == relativePhysicalStats
            ? _value.relativePhysicalStats
            : relativePhysicalStats // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EvolutionDetailModelImpl extends _EvolutionDetailModel {
  const _$EvolutionDetailModelImpl({
    @JsonKey(name: 'min_level') this.minLevel,
    this.item,
    @JsonKey(name: 'held_item') this.heldItem,
    @JsonKey(name: 'min_happiness') this.minHappiness,
    @JsonKey(name: 'min_affection') this.minAffection,
    @JsonKey(name: 'min_beauty') this.minBeauty,
    @JsonKey(name: 'time_of_day') this.timeOfDay,
    @JsonKey(name: 'known_move') this.knownMove,
    @JsonKey(name: 'known_move_type') this.knownMoveType,
    this.location,
    this.gender,
    @JsonKey(name: 'needs_overworld_rain') this.needsOverworldRain,
    @JsonKey(name: 'trade_species') this.tradeSpecies,
    this.trigger,
    @JsonKey(name: 'relative_physical_stats') this.relativePhysicalStats,
  }) : super._();

  factory _$EvolutionDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EvolutionDetailModelImplFromJson(json);

  @override
  @JsonKey(name: 'min_level')
  final int? minLevel;
  @override
  final NamedApiResource? item;
  @override
  @JsonKey(name: 'held_item')
  final NamedApiResource? heldItem;
  @override
  @JsonKey(name: 'min_happiness')
  final int? minHappiness;
  @override
  @JsonKey(name: 'min_affection')
  final int? minAffection;
  @override
  @JsonKey(name: 'min_beauty')
  final int? minBeauty;
  @override
  @JsonKey(name: 'time_of_day')
  final String? timeOfDay;
  @override
  @JsonKey(name: 'known_move')
  final NamedApiResource? knownMove;
  @override
  @JsonKey(name: 'known_move_type')
  final NamedApiResource? knownMoveType;
  @override
  final NamedApiResource? location;
  @override
  final int? gender;
  @override
  @JsonKey(name: 'needs_overworld_rain')
  final bool? needsOverworldRain;
  @override
  @JsonKey(name: 'trade_species')
  final NamedApiResource? tradeSpecies;
  @override
  final NamedApiResource? trigger;
  @override
  @JsonKey(name: 'relative_physical_stats')
  final int? relativePhysicalStats;

  @override
  String toString() {
    return 'EvolutionDetailModel(minLevel: $minLevel, item: $item, heldItem: $heldItem, minHappiness: $minHappiness, minAffection: $minAffection, minBeauty: $minBeauty, timeOfDay: $timeOfDay, knownMove: $knownMove, knownMoveType: $knownMoveType, location: $location, gender: $gender, needsOverworldRain: $needsOverworldRain, tradeSpecies: $tradeSpecies, trigger: $trigger, relativePhysicalStats: $relativePhysicalStats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EvolutionDetailModelImpl &&
            (identical(other.minLevel, minLevel) ||
                other.minLevel == minLevel) &&
            (identical(other.item, item) || other.item == item) &&
            (identical(other.heldItem, heldItem) ||
                other.heldItem == heldItem) &&
            (identical(other.minHappiness, minHappiness) ||
                other.minHappiness == minHappiness) &&
            (identical(other.minAffection, minAffection) ||
                other.minAffection == minAffection) &&
            (identical(other.minBeauty, minBeauty) ||
                other.minBeauty == minBeauty) &&
            (identical(other.timeOfDay, timeOfDay) ||
                other.timeOfDay == timeOfDay) &&
            (identical(other.knownMove, knownMove) ||
                other.knownMove == knownMove) &&
            (identical(other.knownMoveType, knownMoveType) ||
                other.knownMoveType == knownMoveType) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.needsOverworldRain, needsOverworldRain) ||
                other.needsOverworldRain == needsOverworldRain) &&
            (identical(other.tradeSpecies, tradeSpecies) ||
                other.tradeSpecies == tradeSpecies) &&
            (identical(other.trigger, trigger) || other.trigger == trigger) &&
            (identical(other.relativePhysicalStats, relativePhysicalStats) ||
                other.relativePhysicalStats == relativePhysicalStats));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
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
  );

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EvolutionDetailModelImplCopyWith<_$EvolutionDetailModelImpl>
  get copyWith =>
      __$$EvolutionDetailModelImplCopyWithImpl<_$EvolutionDetailModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EvolutionDetailModelImplToJson(this);
  }
}

abstract class _EvolutionDetailModel extends EvolutionDetailModel {
  const factory _EvolutionDetailModel({
    @JsonKey(name: 'min_level') final int? minLevel,
    final NamedApiResource? item,
    @JsonKey(name: 'held_item') final NamedApiResource? heldItem,
    @JsonKey(name: 'min_happiness') final int? minHappiness,
    @JsonKey(name: 'min_affection') final int? minAffection,
    @JsonKey(name: 'min_beauty') final int? minBeauty,
    @JsonKey(name: 'time_of_day') final String? timeOfDay,
    @JsonKey(name: 'known_move') final NamedApiResource? knownMove,
    @JsonKey(name: 'known_move_type') final NamedApiResource? knownMoveType,
    final NamedApiResource? location,
    final int? gender,
    @JsonKey(name: 'needs_overworld_rain') final bool? needsOverworldRain,
    @JsonKey(name: 'trade_species') final NamedApiResource? tradeSpecies,
    final NamedApiResource? trigger,
    @JsonKey(name: 'relative_physical_stats') final int? relativePhysicalStats,
  }) = _$EvolutionDetailModelImpl;
  const _EvolutionDetailModel._() : super._();

  factory _EvolutionDetailModel.fromJson(Map<String, dynamic> json) =
      _$EvolutionDetailModelImpl.fromJson;

  @override
  @JsonKey(name: 'min_level')
  int? get minLevel;
  @override
  NamedApiResource? get item;
  @override
  @JsonKey(name: 'held_item')
  NamedApiResource? get heldItem;
  @override
  @JsonKey(name: 'min_happiness')
  int? get minHappiness;
  @override
  @JsonKey(name: 'min_affection')
  int? get minAffection;
  @override
  @JsonKey(name: 'min_beauty')
  int? get minBeauty;
  @override
  @JsonKey(name: 'time_of_day')
  String? get timeOfDay;
  @override
  @JsonKey(name: 'known_move')
  NamedApiResource? get knownMove;
  @override
  @JsonKey(name: 'known_move_type')
  NamedApiResource? get knownMoveType;
  @override
  NamedApiResource? get location;
  @override
  int? get gender;
  @override
  @JsonKey(name: 'needs_overworld_rain')
  bool? get needsOverworldRain;
  @override
  @JsonKey(name: 'trade_species')
  NamedApiResource? get tradeSpecies;
  @override
  NamedApiResource? get trigger;
  @override
  @JsonKey(name: 'relative_physical_stats')
  int? get relativePhysicalStats;

  /// Create a copy of EvolutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EvolutionDetailModelImplCopyWith<_$EvolutionDetailModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
