// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_species_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PokemonSpeciesModel _$PokemonSpeciesModelFromJson(Map<String, dynamic> json) {
  return _PokemonSpeciesModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonSpeciesModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_legendary')
  bool get isLegendary => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_mythical')
  bool get isMythical => throw _privateConstructorUsedError;
  @JsonKey(name: 'capture_rate')
  int get captureRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'base_happiness')
  int? get baseHappiness => throw _privateConstructorUsedError;
  @JsonKey(name: 'gender_rate')
  int get genderRate => throw _privateConstructorUsedError;
  NamedApiResource? get generation => throw _privateConstructorUsedError;
  NamedApiResource? get habitat => throw _privateConstructorUsedError;
  @JsonKey(name: 'growth_rate')
  NamedApiResource? get growthRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'egg_groups')
  List<NamedApiResource> get eggGroups => throw _privateConstructorUsedError;
  @JsonKey(name: 'flavor_text_entries')
  List<FlavorTextEntryModel> get flavorTextEntries =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'evolution_chain')
  EvolutionChainRefModel? get evolutionChain =>
      throw _privateConstructorUsedError;
  List<VarietyModel> get varieties => throw _privateConstructorUsedError;

  /// Serializes this PokemonSpeciesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonSpeciesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonSpeciesModelCopyWith<PokemonSpeciesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonSpeciesModelCopyWith<$Res> {
  factory $PokemonSpeciesModelCopyWith(
    PokemonSpeciesModel value,
    $Res Function(PokemonSpeciesModel) then,
  ) = _$PokemonSpeciesModelCopyWithImpl<$Res, PokemonSpeciesModel>;
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'is_legendary') bool isLegendary,
    @JsonKey(name: 'is_mythical') bool isMythical,
    @JsonKey(name: 'capture_rate') int captureRate,
    @JsonKey(name: 'base_happiness') int? baseHappiness,
    @JsonKey(name: 'gender_rate') int genderRate,
    NamedApiResource? generation,
    NamedApiResource? habitat,
    @JsonKey(name: 'growth_rate') NamedApiResource? growthRate,
    @JsonKey(name: 'egg_groups') List<NamedApiResource> eggGroups,
    @JsonKey(name: 'flavor_text_entries')
    List<FlavorTextEntryModel> flavorTextEntries,
    @JsonKey(name: 'evolution_chain') EvolutionChainRefModel? evolutionChain,
    List<VarietyModel> varieties,
  });

  $NamedApiResourceCopyWith<$Res>? get generation;
  $NamedApiResourceCopyWith<$Res>? get habitat;
  $NamedApiResourceCopyWith<$Res>? get growthRate;
  $EvolutionChainRefModelCopyWith<$Res>? get evolutionChain;
}

/// @nodoc
class _$PokemonSpeciesModelCopyWithImpl<$Res, $Val extends PokemonSpeciesModel>
    implements $PokemonSpeciesModelCopyWith<$Res> {
  _$PokemonSpeciesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonSpeciesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isLegendary = null,
    Object? isMythical = null,
    Object? captureRate = null,
    Object? baseHappiness = freezed,
    Object? genderRate = null,
    Object? generation = freezed,
    Object? habitat = freezed,
    Object? growthRate = freezed,
    Object? eggGroups = null,
    Object? flavorTextEntries = null,
    Object? evolutionChain = freezed,
    Object? varieties = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            isLegendary: null == isLegendary
                ? _value.isLegendary
                : isLegendary // ignore: cast_nullable_to_non_nullable
                      as bool,
            isMythical: null == isMythical
                ? _value.isMythical
                : isMythical // ignore: cast_nullable_to_non_nullable
                      as bool,
            captureRate: null == captureRate
                ? _value.captureRate
                : captureRate // ignore: cast_nullable_to_non_nullable
                      as int,
            baseHappiness: freezed == baseHappiness
                ? _value.baseHappiness
                : baseHappiness // ignore: cast_nullable_to_non_nullable
                      as int?,
            genderRate: null == genderRate
                ? _value.genderRate
                : genderRate // ignore: cast_nullable_to_non_nullable
                      as int,
            generation: freezed == generation
                ? _value.generation
                : generation // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            habitat: freezed == habitat
                ? _value.habitat
                : habitat // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            growthRate: freezed == growthRate
                ? _value.growthRate
                : growthRate // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            eggGroups: null == eggGroups
                ? _value.eggGroups
                : eggGroups // ignore: cast_nullable_to_non_nullable
                      as List<NamedApiResource>,
            flavorTextEntries: null == flavorTextEntries
                ? _value.flavorTextEntries
                : flavorTextEntries // ignore: cast_nullable_to_non_nullable
                      as List<FlavorTextEntryModel>,
            evolutionChain: freezed == evolutionChain
                ? _value.evolutionChain
                : evolutionChain // ignore: cast_nullable_to_non_nullable
                      as EvolutionChainRefModel?,
            varieties: null == varieties
                ? _value.varieties
                : varieties // ignore: cast_nullable_to_non_nullable
                      as List<VarietyModel>,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonSpeciesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get generation {
    if (_value.generation == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.generation!, (value) {
      return _then(_value.copyWith(generation: value) as $Val);
    });
  }

  /// Create a copy of PokemonSpeciesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get habitat {
    if (_value.habitat == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.habitat!, (value) {
      return _then(_value.copyWith(habitat: value) as $Val);
    });
  }

  /// Create a copy of PokemonSpeciesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get growthRate {
    if (_value.growthRate == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.growthRate!, (value) {
      return _then(_value.copyWith(growthRate: value) as $Val);
    });
  }

  /// Create a copy of PokemonSpeciesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EvolutionChainRefModelCopyWith<$Res>? get evolutionChain {
    if (_value.evolutionChain == null) {
      return null;
    }

    return $EvolutionChainRefModelCopyWith<$Res>(_value.evolutionChain!, (
      value,
    ) {
      return _then(_value.copyWith(evolutionChain: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonSpeciesModelImplCopyWith<$Res>
    implements $PokemonSpeciesModelCopyWith<$Res> {
  factory _$$PokemonSpeciesModelImplCopyWith(
    _$PokemonSpeciesModelImpl value,
    $Res Function(_$PokemonSpeciesModelImpl) then,
  ) = __$$PokemonSpeciesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'is_legendary') bool isLegendary,
    @JsonKey(name: 'is_mythical') bool isMythical,
    @JsonKey(name: 'capture_rate') int captureRate,
    @JsonKey(name: 'base_happiness') int? baseHappiness,
    @JsonKey(name: 'gender_rate') int genderRate,
    NamedApiResource? generation,
    NamedApiResource? habitat,
    @JsonKey(name: 'growth_rate') NamedApiResource? growthRate,
    @JsonKey(name: 'egg_groups') List<NamedApiResource> eggGroups,
    @JsonKey(name: 'flavor_text_entries')
    List<FlavorTextEntryModel> flavorTextEntries,
    @JsonKey(name: 'evolution_chain') EvolutionChainRefModel? evolutionChain,
    List<VarietyModel> varieties,
  });

  @override
  $NamedApiResourceCopyWith<$Res>? get generation;
  @override
  $NamedApiResourceCopyWith<$Res>? get habitat;
  @override
  $NamedApiResourceCopyWith<$Res>? get growthRate;
  @override
  $EvolutionChainRefModelCopyWith<$Res>? get evolutionChain;
}

/// @nodoc
class __$$PokemonSpeciesModelImplCopyWithImpl<$Res>
    extends _$PokemonSpeciesModelCopyWithImpl<$Res, _$PokemonSpeciesModelImpl>
    implements _$$PokemonSpeciesModelImplCopyWith<$Res> {
  __$$PokemonSpeciesModelImplCopyWithImpl(
    _$PokemonSpeciesModelImpl _value,
    $Res Function(_$PokemonSpeciesModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonSpeciesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isLegendary = null,
    Object? isMythical = null,
    Object? captureRate = null,
    Object? baseHappiness = freezed,
    Object? genderRate = null,
    Object? generation = freezed,
    Object? habitat = freezed,
    Object? growthRate = freezed,
    Object? eggGroups = null,
    Object? flavorTextEntries = null,
    Object? evolutionChain = freezed,
    Object? varieties = null,
  }) {
    return _then(
      _$PokemonSpeciesModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        isLegendary: null == isLegendary
            ? _value.isLegendary
            : isLegendary // ignore: cast_nullable_to_non_nullable
                  as bool,
        isMythical: null == isMythical
            ? _value.isMythical
            : isMythical // ignore: cast_nullable_to_non_nullable
                  as bool,
        captureRate: null == captureRate
            ? _value.captureRate
            : captureRate // ignore: cast_nullable_to_non_nullable
                  as int,
        baseHappiness: freezed == baseHappiness
            ? _value.baseHappiness
            : baseHappiness // ignore: cast_nullable_to_non_nullable
                  as int?,
        genderRate: null == genderRate
            ? _value.genderRate
            : genderRate // ignore: cast_nullable_to_non_nullable
                  as int,
        generation: freezed == generation
            ? _value.generation
            : generation // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        habitat: freezed == habitat
            ? _value.habitat
            : habitat // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        growthRate: freezed == growthRate
            ? _value.growthRate
            : growthRate // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        eggGroups: null == eggGroups
            ? _value._eggGroups
            : eggGroups // ignore: cast_nullable_to_non_nullable
                  as List<NamedApiResource>,
        flavorTextEntries: null == flavorTextEntries
            ? _value._flavorTextEntries
            : flavorTextEntries // ignore: cast_nullable_to_non_nullable
                  as List<FlavorTextEntryModel>,
        evolutionChain: freezed == evolutionChain
            ? _value.evolutionChain
            : evolutionChain // ignore: cast_nullable_to_non_nullable
                  as EvolutionChainRefModel?,
        varieties: null == varieties
            ? _value._varieties
            : varieties // ignore: cast_nullable_to_non_nullable
                  as List<VarietyModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonSpeciesModelImpl extends _PokemonSpeciesModel {
  const _$PokemonSpeciesModelImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'is_legendary') required this.isLegendary,
    @JsonKey(name: 'is_mythical') required this.isMythical,
    @JsonKey(name: 'capture_rate') required this.captureRate,
    @JsonKey(name: 'base_happiness') this.baseHappiness,
    @JsonKey(name: 'gender_rate') required this.genderRate,
    this.generation,
    this.habitat,
    @JsonKey(name: 'growth_rate') this.growthRate,
    @JsonKey(name: 'egg_groups')
    final List<NamedApiResource> eggGroups = const [],
    @JsonKey(name: 'flavor_text_entries')
    final List<FlavorTextEntryModel> flavorTextEntries = const [],
    @JsonKey(name: 'evolution_chain') this.evolutionChain,
    final List<VarietyModel> varieties = const [],
  }) : _eggGroups = eggGroups,
       _flavorTextEntries = flavorTextEntries,
       _varieties = varieties,
       super._();

  factory _$PokemonSpeciesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonSpeciesModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  @JsonKey(name: 'is_legendary')
  final bool isLegendary;
  @override
  @JsonKey(name: 'is_mythical')
  final bool isMythical;
  @override
  @JsonKey(name: 'capture_rate')
  final int captureRate;
  @override
  @JsonKey(name: 'base_happiness')
  final int? baseHappiness;
  @override
  @JsonKey(name: 'gender_rate')
  final int genderRate;
  @override
  final NamedApiResource? generation;
  @override
  final NamedApiResource? habitat;
  @override
  @JsonKey(name: 'growth_rate')
  final NamedApiResource? growthRate;
  final List<NamedApiResource> _eggGroups;
  @override
  @JsonKey(name: 'egg_groups')
  List<NamedApiResource> get eggGroups {
    if (_eggGroups is EqualUnmodifiableListView) return _eggGroups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_eggGroups);
  }

  final List<FlavorTextEntryModel> _flavorTextEntries;
  @override
  @JsonKey(name: 'flavor_text_entries')
  List<FlavorTextEntryModel> get flavorTextEntries {
    if (_flavorTextEntries is EqualUnmodifiableListView)
      return _flavorTextEntries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_flavorTextEntries);
  }

  @override
  @JsonKey(name: 'evolution_chain')
  final EvolutionChainRefModel? evolutionChain;
  final List<VarietyModel> _varieties;
  @override
  @JsonKey()
  List<VarietyModel> get varieties {
    if (_varieties is EqualUnmodifiableListView) return _varieties;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_varieties);
  }

  @override
  String toString() {
    return 'PokemonSpeciesModel(id: $id, name: $name, isLegendary: $isLegendary, isMythical: $isMythical, captureRate: $captureRate, baseHappiness: $baseHappiness, genderRate: $genderRate, generation: $generation, habitat: $habitat, growthRate: $growthRate, eggGroups: $eggGroups, flavorTextEntries: $flavorTextEntries, evolutionChain: $evolutionChain, varieties: $varieties)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonSpeciesModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isLegendary, isLegendary) ||
                other.isLegendary == isLegendary) &&
            (identical(other.isMythical, isMythical) ||
                other.isMythical == isMythical) &&
            (identical(other.captureRate, captureRate) ||
                other.captureRate == captureRate) &&
            (identical(other.baseHappiness, baseHappiness) ||
                other.baseHappiness == baseHappiness) &&
            (identical(other.genderRate, genderRate) ||
                other.genderRate == genderRate) &&
            (identical(other.generation, generation) ||
                other.generation == generation) &&
            (identical(other.habitat, habitat) || other.habitat == habitat) &&
            (identical(other.growthRate, growthRate) ||
                other.growthRate == growthRate) &&
            const DeepCollectionEquality().equals(
              other._eggGroups,
              _eggGroups,
            ) &&
            const DeepCollectionEquality().equals(
              other._flavorTextEntries,
              _flavorTextEntries,
            ) &&
            (identical(other.evolutionChain, evolutionChain) ||
                other.evolutionChain == evolutionChain) &&
            const DeepCollectionEquality().equals(
              other._varieties,
              _varieties,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    isLegendary,
    isMythical,
    captureRate,
    baseHappiness,
    genderRate,
    generation,
    habitat,
    growthRate,
    const DeepCollectionEquality().hash(_eggGroups),
    const DeepCollectionEquality().hash(_flavorTextEntries),
    evolutionChain,
    const DeepCollectionEquality().hash(_varieties),
  );

  /// Create a copy of PokemonSpeciesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonSpeciesModelImplCopyWith<_$PokemonSpeciesModelImpl> get copyWith =>
      __$$PokemonSpeciesModelImplCopyWithImpl<_$PokemonSpeciesModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonSpeciesModelImplToJson(this);
  }
}

abstract class _PokemonSpeciesModel extends PokemonSpeciesModel {
  const factory _PokemonSpeciesModel({
    required final int id,
    required final String name,
    @JsonKey(name: 'is_legendary') required final bool isLegendary,
    @JsonKey(name: 'is_mythical') required final bool isMythical,
    @JsonKey(name: 'capture_rate') required final int captureRate,
    @JsonKey(name: 'base_happiness') final int? baseHappiness,
    @JsonKey(name: 'gender_rate') required final int genderRate,
    final NamedApiResource? generation,
    final NamedApiResource? habitat,
    @JsonKey(name: 'growth_rate') final NamedApiResource? growthRate,
    @JsonKey(name: 'egg_groups') final List<NamedApiResource> eggGroups,
    @JsonKey(name: 'flavor_text_entries')
    final List<FlavorTextEntryModel> flavorTextEntries,
    @JsonKey(name: 'evolution_chain')
    final EvolutionChainRefModel? evolutionChain,
    final List<VarietyModel> varieties,
  }) = _$PokemonSpeciesModelImpl;
  const _PokemonSpeciesModel._() : super._();

  factory _PokemonSpeciesModel.fromJson(Map<String, dynamic> json) =
      _$PokemonSpeciesModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'is_legendary')
  bool get isLegendary;
  @override
  @JsonKey(name: 'is_mythical')
  bool get isMythical;
  @override
  @JsonKey(name: 'capture_rate')
  int get captureRate;
  @override
  @JsonKey(name: 'base_happiness')
  int? get baseHappiness;
  @override
  @JsonKey(name: 'gender_rate')
  int get genderRate;
  @override
  NamedApiResource? get generation;
  @override
  NamedApiResource? get habitat;
  @override
  @JsonKey(name: 'growth_rate')
  NamedApiResource? get growthRate;
  @override
  @JsonKey(name: 'egg_groups')
  List<NamedApiResource> get eggGroups;
  @override
  @JsonKey(name: 'flavor_text_entries')
  List<FlavorTextEntryModel> get flavorTextEntries;
  @override
  @JsonKey(name: 'evolution_chain')
  EvolutionChainRefModel? get evolutionChain;
  @override
  List<VarietyModel> get varieties;

  /// Create a copy of PokemonSpeciesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonSpeciesModelImplCopyWith<_$PokemonSpeciesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FlavorTextEntryModel _$FlavorTextEntryModelFromJson(Map<String, dynamic> json) {
  return _FlavorTextEntryModel.fromJson(json);
}

/// @nodoc
mixin _$FlavorTextEntryModel {
  @JsonKey(name: 'flavor_text')
  String get flavorText => throw _privateConstructorUsedError;
  NamedApiResource get language => throw _privateConstructorUsedError;
  NamedApiResource get version => throw _privateConstructorUsedError;

  /// Serializes this FlavorTextEntryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FlavorTextEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FlavorTextEntryModelCopyWith<FlavorTextEntryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FlavorTextEntryModelCopyWith<$Res> {
  factory $FlavorTextEntryModelCopyWith(
    FlavorTextEntryModel value,
    $Res Function(FlavorTextEntryModel) then,
  ) = _$FlavorTextEntryModelCopyWithImpl<$Res, FlavorTextEntryModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'flavor_text') String flavorText,
    NamedApiResource language,
    NamedApiResource version,
  });

  $NamedApiResourceCopyWith<$Res> get language;
  $NamedApiResourceCopyWith<$Res> get version;
}

/// @nodoc
class _$FlavorTextEntryModelCopyWithImpl<
  $Res,
  $Val extends FlavorTextEntryModel
>
    implements $FlavorTextEntryModelCopyWith<$Res> {
  _$FlavorTextEntryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FlavorTextEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flavorText = null,
    Object? language = null,
    Object? version = null,
  }) {
    return _then(
      _value.copyWith(
            flavorText: null == flavorText
                ? _value.flavorText
                : flavorText // ignore: cast_nullable_to_non_nullable
                      as String,
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
            version: null == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
          )
          as $Val,
    );
  }

  /// Create a copy of FlavorTextEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get language {
    return $NamedApiResourceCopyWith<$Res>(_value.language, (value) {
      return _then(_value.copyWith(language: value) as $Val);
    });
  }

  /// Create a copy of FlavorTextEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get version {
    return $NamedApiResourceCopyWith<$Res>(_value.version, (value) {
      return _then(_value.copyWith(version: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FlavorTextEntryModelImplCopyWith<$Res>
    implements $FlavorTextEntryModelCopyWith<$Res> {
  factory _$$FlavorTextEntryModelImplCopyWith(
    _$FlavorTextEntryModelImpl value,
    $Res Function(_$FlavorTextEntryModelImpl) then,
  ) = __$$FlavorTextEntryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'flavor_text') String flavorText,
    NamedApiResource language,
    NamedApiResource version,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get language;
  @override
  $NamedApiResourceCopyWith<$Res> get version;
}

/// @nodoc
class __$$FlavorTextEntryModelImplCopyWithImpl<$Res>
    extends _$FlavorTextEntryModelCopyWithImpl<$Res, _$FlavorTextEntryModelImpl>
    implements _$$FlavorTextEntryModelImplCopyWith<$Res> {
  __$$FlavorTextEntryModelImplCopyWithImpl(
    _$FlavorTextEntryModelImpl _value,
    $Res Function(_$FlavorTextEntryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FlavorTextEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flavorText = null,
    Object? language = null,
    Object? version = null,
  }) {
    return _then(
      _$FlavorTextEntryModelImpl(
        flavorText: null == flavorText
            ? _value.flavorText
            : flavorText // ignore: cast_nullable_to_non_nullable
                  as String,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
        version: null == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FlavorTextEntryModelImpl implements _FlavorTextEntryModel {
  const _$FlavorTextEntryModelImpl({
    @JsonKey(name: 'flavor_text') required this.flavorText,
    required this.language,
    required this.version,
  });

  factory _$FlavorTextEntryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FlavorTextEntryModelImplFromJson(json);

  @override
  @JsonKey(name: 'flavor_text')
  final String flavorText;
  @override
  final NamedApiResource language;
  @override
  final NamedApiResource version;

  @override
  String toString() {
    return 'FlavorTextEntryModel(flavorText: $flavorText, language: $language, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FlavorTextEntryModelImpl &&
            (identical(other.flavorText, flavorText) ||
                other.flavorText == flavorText) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flavorText, language, version);

  /// Create a copy of FlavorTextEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FlavorTextEntryModelImplCopyWith<_$FlavorTextEntryModelImpl>
  get copyWith =>
      __$$FlavorTextEntryModelImplCopyWithImpl<_$FlavorTextEntryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FlavorTextEntryModelImplToJson(this);
  }
}

abstract class _FlavorTextEntryModel implements FlavorTextEntryModel {
  const factory _FlavorTextEntryModel({
    @JsonKey(name: 'flavor_text') required final String flavorText,
    required final NamedApiResource language,
    required final NamedApiResource version,
  }) = _$FlavorTextEntryModelImpl;

  factory _FlavorTextEntryModel.fromJson(Map<String, dynamic> json) =
      _$FlavorTextEntryModelImpl.fromJson;

  @override
  @JsonKey(name: 'flavor_text')
  String get flavorText;
  @override
  NamedApiResource get language;
  @override
  NamedApiResource get version;

  /// Create a copy of FlavorTextEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FlavorTextEntryModelImplCopyWith<_$FlavorTextEntryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

EvolutionChainRefModel _$EvolutionChainRefModelFromJson(
  Map<String, dynamic> json,
) {
  return _EvolutionChainRefModel.fromJson(json);
}

/// @nodoc
mixin _$EvolutionChainRefModel {
  String get url => throw _privateConstructorUsedError;

  /// Serializes this EvolutionChainRefModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EvolutionChainRefModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EvolutionChainRefModelCopyWith<EvolutionChainRefModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EvolutionChainRefModelCopyWith<$Res> {
  factory $EvolutionChainRefModelCopyWith(
    EvolutionChainRefModel value,
    $Res Function(EvolutionChainRefModel) then,
  ) = _$EvolutionChainRefModelCopyWithImpl<$Res, EvolutionChainRefModel>;
  @useResult
  $Res call({String url});
}

/// @nodoc
class _$EvolutionChainRefModelCopyWithImpl<
  $Res,
  $Val extends EvolutionChainRefModel
>
    implements $EvolutionChainRefModelCopyWith<$Res> {
  _$EvolutionChainRefModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EvolutionChainRefModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? url = null}) {
    return _then(
      _value.copyWith(
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EvolutionChainRefModelImplCopyWith<$Res>
    implements $EvolutionChainRefModelCopyWith<$Res> {
  factory _$$EvolutionChainRefModelImplCopyWith(
    _$EvolutionChainRefModelImpl value,
    $Res Function(_$EvolutionChainRefModelImpl) then,
  ) = __$$EvolutionChainRefModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String url});
}

/// @nodoc
class __$$EvolutionChainRefModelImplCopyWithImpl<$Res>
    extends
        _$EvolutionChainRefModelCopyWithImpl<$Res, _$EvolutionChainRefModelImpl>
    implements _$$EvolutionChainRefModelImplCopyWith<$Res> {
  __$$EvolutionChainRefModelImplCopyWithImpl(
    _$EvolutionChainRefModelImpl _value,
    $Res Function(_$EvolutionChainRefModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EvolutionChainRefModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? url = null}) {
    return _then(
      _$EvolutionChainRefModelImpl(
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EvolutionChainRefModelImpl implements _EvolutionChainRefModel {
  const _$EvolutionChainRefModelImpl({required this.url});

  factory _$EvolutionChainRefModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EvolutionChainRefModelImplFromJson(json);

  @override
  final String url;

  @override
  String toString() {
    return 'EvolutionChainRefModel(url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EvolutionChainRefModelImpl &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, url);

  /// Create a copy of EvolutionChainRefModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EvolutionChainRefModelImplCopyWith<_$EvolutionChainRefModelImpl>
  get copyWith =>
      __$$EvolutionChainRefModelImplCopyWithImpl<_$EvolutionChainRefModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EvolutionChainRefModelImplToJson(this);
  }
}

abstract class _EvolutionChainRefModel implements EvolutionChainRefModel {
  const factory _EvolutionChainRefModel({required final String url}) =
      _$EvolutionChainRefModelImpl;

  factory _EvolutionChainRefModel.fromJson(Map<String, dynamic> json) =
      _$EvolutionChainRefModelImpl.fromJson;

  @override
  String get url;

  /// Create a copy of EvolutionChainRefModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EvolutionChainRefModelImplCopyWith<_$EvolutionChainRefModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

VarietyModel _$VarietyModelFromJson(Map<String, dynamic> json) {
  return _VarietyModel.fromJson(json);
}

/// @nodoc
mixin _$VarietyModel {
  @JsonKey(name: 'is_default')
  bool get isDefault => throw _privateConstructorUsedError;
  NamedApiResource get pokemon => throw _privateConstructorUsedError;

  /// Serializes this VarietyModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VarietyModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VarietyModelCopyWith<VarietyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VarietyModelCopyWith<$Res> {
  factory $VarietyModelCopyWith(
    VarietyModel value,
    $Res Function(VarietyModel) then,
  ) = _$VarietyModelCopyWithImpl<$Res, VarietyModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'is_default') bool isDefault,
    NamedApiResource pokemon,
  });

  $NamedApiResourceCopyWith<$Res> get pokemon;
}

/// @nodoc
class _$VarietyModelCopyWithImpl<$Res, $Val extends VarietyModel>
    implements $VarietyModelCopyWith<$Res> {
  _$VarietyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VarietyModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? isDefault = null, Object? pokemon = null}) {
    return _then(
      _value.copyWith(
            isDefault: null == isDefault
                ? _value.isDefault
                : isDefault // ignore: cast_nullable_to_non_nullable
                      as bool,
            pokemon: null == pokemon
                ? _value.pokemon
                : pokemon // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
          )
          as $Val,
    );
  }

  /// Create a copy of VarietyModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get pokemon {
    return $NamedApiResourceCopyWith<$Res>(_value.pokemon, (value) {
      return _then(_value.copyWith(pokemon: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$VarietyModelImplCopyWith<$Res>
    implements $VarietyModelCopyWith<$Res> {
  factory _$$VarietyModelImplCopyWith(
    _$VarietyModelImpl value,
    $Res Function(_$VarietyModelImpl) then,
  ) = __$$VarietyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'is_default') bool isDefault,
    NamedApiResource pokemon,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get pokemon;
}

/// @nodoc
class __$$VarietyModelImplCopyWithImpl<$Res>
    extends _$VarietyModelCopyWithImpl<$Res, _$VarietyModelImpl>
    implements _$$VarietyModelImplCopyWith<$Res> {
  __$$VarietyModelImplCopyWithImpl(
    _$VarietyModelImpl _value,
    $Res Function(_$VarietyModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VarietyModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? isDefault = null, Object? pokemon = null}) {
    return _then(
      _$VarietyModelImpl(
        isDefault: null == isDefault
            ? _value.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        pokemon: null == pokemon
            ? _value.pokemon
            : pokemon // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VarietyModelImpl implements _VarietyModel {
  const _$VarietyModelImpl({
    @JsonKey(name: 'is_default') required this.isDefault,
    required this.pokemon,
  });

  factory _$VarietyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$VarietyModelImplFromJson(json);

  @override
  @JsonKey(name: 'is_default')
  final bool isDefault;
  @override
  final NamedApiResource pokemon;

  @override
  String toString() {
    return 'VarietyModel(isDefault: $isDefault, pokemon: $pokemon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VarietyModelImpl &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.pokemon, pokemon) || other.pokemon == pokemon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isDefault, pokemon);

  /// Create a copy of VarietyModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VarietyModelImplCopyWith<_$VarietyModelImpl> get copyWith =>
      __$$VarietyModelImplCopyWithImpl<_$VarietyModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VarietyModelImplToJson(this);
  }
}

abstract class _VarietyModel implements VarietyModel {
  const factory _VarietyModel({
    @JsonKey(name: 'is_default') required final bool isDefault,
    required final NamedApiResource pokemon,
  }) = _$VarietyModelImpl;

  factory _VarietyModel.fromJson(Map<String, dynamic> json) =
      _$VarietyModelImpl.fromJson;

  @override
  @JsonKey(name: 'is_default')
  bool get isDefault;
  @override
  NamedApiResource get pokemon;

  /// Create a copy of VarietyModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VarietyModelImplCopyWith<_$VarietyModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
