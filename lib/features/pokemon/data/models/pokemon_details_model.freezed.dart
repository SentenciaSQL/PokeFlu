// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PokemonDetailsModel _$PokemonDetailsModelFromJson(Map<String, dynamic> json) {
  return _PokemonDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonDetailsModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get height => throw _privateConstructorUsedError;
  int get weight => throw _privateConstructorUsedError;
  @JsonKey(name: 'base_experience')
  int? get baseExperience => throw _privateConstructorUsedError;
  List<PokemonTypeSlotModel> get types => throw _privateConstructorUsedError;
  List<PokemonAbilitySlotModel> get abilities =>
      throw _privateConstructorUsedError;
  List<PokemonStatSlotModel> get stats => throw _privateConstructorUsedError;
  List<PokemonMoveSlotModel> get moves => throw _privateConstructorUsedError;
  PokemonSpritesModel get sprites => throw _privateConstructorUsedError;
  List<NamedApiResource> get forms => throw _privateConstructorUsedError;
  NamedApiResource? get species => throw _privateConstructorUsedError;

  /// Serializes this PokemonDetailsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonDetailsModelCopyWith<PokemonDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonDetailsModelCopyWith<$Res> {
  factory $PokemonDetailsModelCopyWith(
    PokemonDetailsModel value,
    $Res Function(PokemonDetailsModel) then,
  ) = _$PokemonDetailsModelCopyWithImpl<$Res, PokemonDetailsModel>;
  @useResult
  $Res call({
    int id,
    String name,
    int height,
    int weight,
    @JsonKey(name: 'base_experience') int? baseExperience,
    List<PokemonTypeSlotModel> types,
    List<PokemonAbilitySlotModel> abilities,
    List<PokemonStatSlotModel> stats,
    List<PokemonMoveSlotModel> moves,
    PokemonSpritesModel sprites,
    List<NamedApiResource> forms,
    NamedApiResource? species,
  });

  $PokemonSpritesModelCopyWith<$Res> get sprites;
  $NamedApiResourceCopyWith<$Res>? get species;
}

/// @nodoc
class _$PokemonDetailsModelCopyWithImpl<$Res, $Val extends PokemonDetailsModel>
    implements $PokemonDetailsModelCopyWith<$Res> {
  _$PokemonDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? height = null,
    Object? weight = null,
    Object? baseExperience = freezed,
    Object? types = null,
    Object? abilities = null,
    Object? stats = null,
    Object? moves = null,
    Object? sprites = null,
    Object? forms = null,
    Object? species = freezed,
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
            height: null == height
                ? _value.height
                : height // ignore: cast_nullable_to_non_nullable
                      as int,
            weight: null == weight
                ? _value.weight
                : weight // ignore: cast_nullable_to_non_nullable
                      as int,
            baseExperience: freezed == baseExperience
                ? _value.baseExperience
                : baseExperience // ignore: cast_nullable_to_non_nullable
                      as int?,
            types: null == types
                ? _value.types
                : types // ignore: cast_nullable_to_non_nullable
                      as List<PokemonTypeSlotModel>,
            abilities: null == abilities
                ? _value.abilities
                : abilities // ignore: cast_nullable_to_non_nullable
                      as List<PokemonAbilitySlotModel>,
            stats: null == stats
                ? _value.stats
                : stats // ignore: cast_nullable_to_non_nullable
                      as List<PokemonStatSlotModel>,
            moves: null == moves
                ? _value.moves
                : moves // ignore: cast_nullable_to_non_nullable
                      as List<PokemonMoveSlotModel>,
            sprites: null == sprites
                ? _value.sprites
                : sprites // ignore: cast_nullable_to_non_nullable
                      as PokemonSpritesModel,
            forms: null == forms
                ? _value.forms
                : forms // ignore: cast_nullable_to_non_nullable
                      as List<NamedApiResource>,
            species: freezed == species
                ? _value.species
                : species // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PokemonSpritesModelCopyWith<$Res> get sprites {
    return $PokemonSpritesModelCopyWith<$Res>(_value.sprites, (value) {
      return _then(_value.copyWith(sprites: value) as $Val);
    });
  }

  /// Create a copy of PokemonDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get species {
    if (_value.species == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.species!, (value) {
      return _then(_value.copyWith(species: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonDetailsModelImplCopyWith<$Res>
    implements $PokemonDetailsModelCopyWith<$Res> {
  factory _$$PokemonDetailsModelImplCopyWith(
    _$PokemonDetailsModelImpl value,
    $Res Function(_$PokemonDetailsModelImpl) then,
  ) = __$$PokemonDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    int height,
    int weight,
    @JsonKey(name: 'base_experience') int? baseExperience,
    List<PokemonTypeSlotModel> types,
    List<PokemonAbilitySlotModel> abilities,
    List<PokemonStatSlotModel> stats,
    List<PokemonMoveSlotModel> moves,
    PokemonSpritesModel sprites,
    List<NamedApiResource> forms,
    NamedApiResource? species,
  });

  @override
  $PokemonSpritesModelCopyWith<$Res> get sprites;
  @override
  $NamedApiResourceCopyWith<$Res>? get species;
}

/// @nodoc
class __$$PokemonDetailsModelImplCopyWithImpl<$Res>
    extends _$PokemonDetailsModelCopyWithImpl<$Res, _$PokemonDetailsModelImpl>
    implements _$$PokemonDetailsModelImplCopyWith<$Res> {
  __$$PokemonDetailsModelImplCopyWithImpl(
    _$PokemonDetailsModelImpl _value,
    $Res Function(_$PokemonDetailsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? height = null,
    Object? weight = null,
    Object? baseExperience = freezed,
    Object? types = null,
    Object? abilities = null,
    Object? stats = null,
    Object? moves = null,
    Object? sprites = null,
    Object? forms = null,
    Object? species = freezed,
  }) {
    return _then(
      _$PokemonDetailsModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        height: null == height
            ? _value.height
            : height // ignore: cast_nullable_to_non_nullable
                  as int,
        weight: null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as int,
        baseExperience: freezed == baseExperience
            ? _value.baseExperience
            : baseExperience // ignore: cast_nullable_to_non_nullable
                  as int?,
        types: null == types
            ? _value._types
            : types // ignore: cast_nullable_to_non_nullable
                  as List<PokemonTypeSlotModel>,
        abilities: null == abilities
            ? _value._abilities
            : abilities // ignore: cast_nullable_to_non_nullable
                  as List<PokemonAbilitySlotModel>,
        stats: null == stats
            ? _value._stats
            : stats // ignore: cast_nullable_to_non_nullable
                  as List<PokemonStatSlotModel>,
        moves: null == moves
            ? _value._moves
            : moves // ignore: cast_nullable_to_non_nullable
                  as List<PokemonMoveSlotModel>,
        sprites: null == sprites
            ? _value.sprites
            : sprites // ignore: cast_nullable_to_non_nullable
                  as PokemonSpritesModel,
        forms: null == forms
            ? _value._forms
            : forms // ignore: cast_nullable_to_non_nullable
                  as List<NamedApiResource>,
        species: freezed == species
            ? _value.species
            : species // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonDetailsModelImpl extends _PokemonDetailsModel {
  const _$PokemonDetailsModelImpl({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    @JsonKey(name: 'base_experience') this.baseExperience,
    required final List<PokemonTypeSlotModel> types,
    required final List<PokemonAbilitySlotModel> abilities,
    required final List<PokemonStatSlotModel> stats,
    required final List<PokemonMoveSlotModel> moves,
    required this.sprites,
    final List<NamedApiResource> forms = const [],
    this.species,
  }) : _types = types,
       _abilities = abilities,
       _stats = stats,
       _moves = moves,
       _forms = forms,
       super._();

  factory _$PokemonDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonDetailsModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final int height;
  @override
  final int weight;
  @override
  @JsonKey(name: 'base_experience')
  final int? baseExperience;
  final List<PokemonTypeSlotModel> _types;
  @override
  List<PokemonTypeSlotModel> get types {
    if (_types is EqualUnmodifiableListView) return _types;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_types);
  }

  final List<PokemonAbilitySlotModel> _abilities;
  @override
  List<PokemonAbilitySlotModel> get abilities {
    if (_abilities is EqualUnmodifiableListView) return _abilities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_abilities);
  }

  final List<PokemonStatSlotModel> _stats;
  @override
  List<PokemonStatSlotModel> get stats {
    if (_stats is EqualUnmodifiableListView) return _stats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stats);
  }

  final List<PokemonMoveSlotModel> _moves;
  @override
  List<PokemonMoveSlotModel> get moves {
    if (_moves is EqualUnmodifiableListView) return _moves;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_moves);
  }

  @override
  final PokemonSpritesModel sprites;
  final List<NamedApiResource> _forms;
  @override
  @JsonKey()
  List<NamedApiResource> get forms {
    if (_forms is EqualUnmodifiableListView) return _forms;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_forms);
  }

  @override
  final NamedApiResource? species;

  @override
  String toString() {
    return 'PokemonDetailsModel(id: $id, name: $name, height: $height, weight: $weight, baseExperience: $baseExperience, types: $types, abilities: $abilities, stats: $stats, moves: $moves, sprites: $sprites, forms: $forms, species: $species)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonDetailsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.baseExperience, baseExperience) ||
                other.baseExperience == baseExperience) &&
            const DeepCollectionEquality().equals(other._types, _types) &&
            const DeepCollectionEquality().equals(
              other._abilities,
              _abilities,
            ) &&
            const DeepCollectionEquality().equals(other._stats, _stats) &&
            const DeepCollectionEquality().equals(other._moves, _moves) &&
            (identical(other.sprites, sprites) || other.sprites == sprites) &&
            const DeepCollectionEquality().equals(other._forms, _forms) &&
            (identical(other.species, species) || other.species == species));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    height,
    weight,
    baseExperience,
    const DeepCollectionEquality().hash(_types),
    const DeepCollectionEquality().hash(_abilities),
    const DeepCollectionEquality().hash(_stats),
    const DeepCollectionEquality().hash(_moves),
    sprites,
    const DeepCollectionEquality().hash(_forms),
    species,
  );

  /// Create a copy of PokemonDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonDetailsModelImplCopyWith<_$PokemonDetailsModelImpl> get copyWith =>
      __$$PokemonDetailsModelImplCopyWithImpl<_$PokemonDetailsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonDetailsModelImplToJson(this);
  }
}

abstract class _PokemonDetailsModel extends PokemonDetailsModel {
  const factory _PokemonDetailsModel({
    required final int id,
    required final String name,
    required final int height,
    required final int weight,
    @JsonKey(name: 'base_experience') final int? baseExperience,
    required final List<PokemonTypeSlotModel> types,
    required final List<PokemonAbilitySlotModel> abilities,
    required final List<PokemonStatSlotModel> stats,
    required final List<PokemonMoveSlotModel> moves,
    required final PokemonSpritesModel sprites,
    final List<NamedApiResource> forms,
    final NamedApiResource? species,
  }) = _$PokemonDetailsModelImpl;
  const _PokemonDetailsModel._() : super._();

  factory _PokemonDetailsModel.fromJson(Map<String, dynamic> json) =
      _$PokemonDetailsModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  int get height;
  @override
  int get weight;
  @override
  @JsonKey(name: 'base_experience')
  int? get baseExperience;
  @override
  List<PokemonTypeSlotModel> get types;
  @override
  List<PokemonAbilitySlotModel> get abilities;
  @override
  List<PokemonStatSlotModel> get stats;
  @override
  List<PokemonMoveSlotModel> get moves;
  @override
  PokemonSpritesModel get sprites;
  @override
  List<NamedApiResource> get forms;
  @override
  NamedApiResource? get species;

  /// Create a copy of PokemonDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonDetailsModelImplCopyWith<_$PokemonDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonTypeSlotModel _$PokemonTypeSlotModelFromJson(Map<String, dynamic> json) {
  return _PokemonTypeSlotModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonTypeSlotModel {
  int get slot => throw _privateConstructorUsedError;
  NamedApiResource get type => throw _privateConstructorUsedError;

  /// Serializes this PokemonTypeSlotModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonTypeSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonTypeSlotModelCopyWith<PokemonTypeSlotModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonTypeSlotModelCopyWith<$Res> {
  factory $PokemonTypeSlotModelCopyWith(
    PokemonTypeSlotModel value,
    $Res Function(PokemonTypeSlotModel) then,
  ) = _$PokemonTypeSlotModelCopyWithImpl<$Res, PokemonTypeSlotModel>;
  @useResult
  $Res call({int slot, NamedApiResource type});

  $NamedApiResourceCopyWith<$Res> get type;
}

/// @nodoc
class _$PokemonTypeSlotModelCopyWithImpl<
  $Res,
  $Val extends PokemonTypeSlotModel
>
    implements $PokemonTypeSlotModelCopyWith<$Res> {
  _$PokemonTypeSlotModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonTypeSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? slot = null, Object? type = null}) {
    return _then(
      _value.copyWith(
            slot: null == slot
                ? _value.slot
                : slot // ignore: cast_nullable_to_non_nullable
                      as int,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonTypeSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get type {
    return $NamedApiResourceCopyWith<$Res>(_value.type, (value) {
      return _then(_value.copyWith(type: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonTypeSlotModelImplCopyWith<$Res>
    implements $PokemonTypeSlotModelCopyWith<$Res> {
  factory _$$PokemonTypeSlotModelImplCopyWith(
    _$PokemonTypeSlotModelImpl value,
    $Res Function(_$PokemonTypeSlotModelImpl) then,
  ) = __$$PokemonTypeSlotModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int slot, NamedApiResource type});

  @override
  $NamedApiResourceCopyWith<$Res> get type;
}

/// @nodoc
class __$$PokemonTypeSlotModelImplCopyWithImpl<$Res>
    extends _$PokemonTypeSlotModelCopyWithImpl<$Res, _$PokemonTypeSlotModelImpl>
    implements _$$PokemonTypeSlotModelImplCopyWith<$Res> {
  __$$PokemonTypeSlotModelImplCopyWithImpl(
    _$PokemonTypeSlotModelImpl _value,
    $Res Function(_$PokemonTypeSlotModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonTypeSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? slot = null, Object? type = null}) {
    return _then(
      _$PokemonTypeSlotModelImpl(
        slot: null == slot
            ? _value.slot
            : slot // ignore: cast_nullable_to_non_nullable
                  as int,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonTypeSlotModelImpl implements _PokemonTypeSlotModel {
  const _$PokemonTypeSlotModelImpl({required this.slot, required this.type});

  factory _$PokemonTypeSlotModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonTypeSlotModelImplFromJson(json);

  @override
  final int slot;
  @override
  final NamedApiResource type;

  @override
  String toString() {
    return 'PokemonTypeSlotModel(slot: $slot, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonTypeSlotModelImpl &&
            (identical(other.slot, slot) || other.slot == slot) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, slot, type);

  /// Create a copy of PokemonTypeSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonTypeSlotModelImplCopyWith<_$PokemonTypeSlotModelImpl>
  get copyWith =>
      __$$PokemonTypeSlotModelImplCopyWithImpl<_$PokemonTypeSlotModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonTypeSlotModelImplToJson(this);
  }
}

abstract class _PokemonTypeSlotModel implements PokemonTypeSlotModel {
  const factory _PokemonTypeSlotModel({
    required final int slot,
    required final NamedApiResource type,
  }) = _$PokemonTypeSlotModelImpl;

  factory _PokemonTypeSlotModel.fromJson(Map<String, dynamic> json) =
      _$PokemonTypeSlotModelImpl.fromJson;

  @override
  int get slot;
  @override
  NamedApiResource get type;

  /// Create a copy of PokemonTypeSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonTypeSlotModelImplCopyWith<_$PokemonTypeSlotModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PokemonAbilitySlotModel _$PokemonAbilitySlotModelFromJson(
  Map<String, dynamic> json,
) {
  return _PokemonAbilitySlotModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonAbilitySlotModel {
  NamedApiResource get ability => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_hidden')
  bool get isHidden => throw _privateConstructorUsedError;
  int get slot => throw _privateConstructorUsedError;

  /// Serializes this PokemonAbilitySlotModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonAbilitySlotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonAbilitySlotModelCopyWith<PokemonAbilitySlotModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonAbilitySlotModelCopyWith<$Res> {
  factory $PokemonAbilitySlotModelCopyWith(
    PokemonAbilitySlotModel value,
    $Res Function(PokemonAbilitySlotModel) then,
  ) = _$PokemonAbilitySlotModelCopyWithImpl<$Res, PokemonAbilitySlotModel>;
  @useResult
  $Res call({
    NamedApiResource ability,
    @JsonKey(name: 'is_hidden') bool isHidden,
    int slot,
  });

  $NamedApiResourceCopyWith<$Res> get ability;
}

/// @nodoc
class _$PokemonAbilitySlotModelCopyWithImpl<
  $Res,
  $Val extends PokemonAbilitySlotModel
>
    implements $PokemonAbilitySlotModelCopyWith<$Res> {
  _$PokemonAbilitySlotModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonAbilitySlotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ability = null,
    Object? isHidden = null,
    Object? slot = null,
  }) {
    return _then(
      _value.copyWith(
            ability: null == ability
                ? _value.ability
                : ability // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
            isHidden: null == isHidden
                ? _value.isHidden
                : isHidden // ignore: cast_nullable_to_non_nullable
                      as bool,
            slot: null == slot
                ? _value.slot
                : slot // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonAbilitySlotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get ability {
    return $NamedApiResourceCopyWith<$Res>(_value.ability, (value) {
      return _then(_value.copyWith(ability: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonAbilitySlotModelImplCopyWith<$Res>
    implements $PokemonAbilitySlotModelCopyWith<$Res> {
  factory _$$PokemonAbilitySlotModelImplCopyWith(
    _$PokemonAbilitySlotModelImpl value,
    $Res Function(_$PokemonAbilitySlotModelImpl) then,
  ) = __$$PokemonAbilitySlotModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    NamedApiResource ability,
    @JsonKey(name: 'is_hidden') bool isHidden,
    int slot,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get ability;
}

/// @nodoc
class __$$PokemonAbilitySlotModelImplCopyWithImpl<$Res>
    extends
        _$PokemonAbilitySlotModelCopyWithImpl<
          $Res,
          _$PokemonAbilitySlotModelImpl
        >
    implements _$$PokemonAbilitySlotModelImplCopyWith<$Res> {
  __$$PokemonAbilitySlotModelImplCopyWithImpl(
    _$PokemonAbilitySlotModelImpl _value,
    $Res Function(_$PokemonAbilitySlotModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonAbilitySlotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ability = null,
    Object? isHidden = null,
    Object? slot = null,
  }) {
    return _then(
      _$PokemonAbilitySlotModelImpl(
        ability: null == ability
            ? _value.ability
            : ability // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
        isHidden: null == isHidden
            ? _value.isHidden
            : isHidden // ignore: cast_nullable_to_non_nullable
                  as bool,
        slot: null == slot
            ? _value.slot
            : slot // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonAbilitySlotModelImpl implements _PokemonAbilitySlotModel {
  const _$PokemonAbilitySlotModelImpl({
    required this.ability,
    @JsonKey(name: 'is_hidden') required this.isHidden,
    required this.slot,
  });

  factory _$PokemonAbilitySlotModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonAbilitySlotModelImplFromJson(json);

  @override
  final NamedApiResource ability;
  @override
  @JsonKey(name: 'is_hidden')
  final bool isHidden;
  @override
  final int slot;

  @override
  String toString() {
    return 'PokemonAbilitySlotModel(ability: $ability, isHidden: $isHidden, slot: $slot)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonAbilitySlotModelImpl &&
            (identical(other.ability, ability) || other.ability == ability) &&
            (identical(other.isHidden, isHidden) ||
                other.isHidden == isHidden) &&
            (identical(other.slot, slot) || other.slot == slot));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, ability, isHidden, slot);

  /// Create a copy of PokemonAbilitySlotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonAbilitySlotModelImplCopyWith<_$PokemonAbilitySlotModelImpl>
  get copyWith =>
      __$$PokemonAbilitySlotModelImplCopyWithImpl<
        _$PokemonAbilitySlotModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonAbilitySlotModelImplToJson(this);
  }
}

abstract class _PokemonAbilitySlotModel implements PokemonAbilitySlotModel {
  const factory _PokemonAbilitySlotModel({
    required final NamedApiResource ability,
    @JsonKey(name: 'is_hidden') required final bool isHidden,
    required final int slot,
  }) = _$PokemonAbilitySlotModelImpl;

  factory _PokemonAbilitySlotModel.fromJson(Map<String, dynamic> json) =
      _$PokemonAbilitySlotModelImpl.fromJson;

  @override
  NamedApiResource get ability;
  @override
  @JsonKey(name: 'is_hidden')
  bool get isHidden;
  @override
  int get slot;

  /// Create a copy of PokemonAbilitySlotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonAbilitySlotModelImplCopyWith<_$PokemonAbilitySlotModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PokemonStatSlotModel _$PokemonStatSlotModelFromJson(Map<String, dynamic> json) {
  return _PokemonStatSlotModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonStatSlotModel {
  @JsonKey(name: 'base_stat')
  int get baseStat => throw _privateConstructorUsedError;
  int get effort => throw _privateConstructorUsedError;
  NamedApiResource get stat => throw _privateConstructorUsedError;

  /// Serializes this PokemonStatSlotModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonStatSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonStatSlotModelCopyWith<PokemonStatSlotModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonStatSlotModelCopyWith<$Res> {
  factory $PokemonStatSlotModelCopyWith(
    PokemonStatSlotModel value,
    $Res Function(PokemonStatSlotModel) then,
  ) = _$PokemonStatSlotModelCopyWithImpl<$Res, PokemonStatSlotModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'base_stat') int baseStat,
    int effort,
    NamedApiResource stat,
  });

  $NamedApiResourceCopyWith<$Res> get stat;
}

/// @nodoc
class _$PokemonStatSlotModelCopyWithImpl<
  $Res,
  $Val extends PokemonStatSlotModel
>
    implements $PokemonStatSlotModelCopyWith<$Res> {
  _$PokemonStatSlotModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonStatSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseStat = null,
    Object? effort = null,
    Object? stat = null,
  }) {
    return _then(
      _value.copyWith(
            baseStat: null == baseStat
                ? _value.baseStat
                : baseStat // ignore: cast_nullable_to_non_nullable
                      as int,
            effort: null == effort
                ? _value.effort
                : effort // ignore: cast_nullable_to_non_nullable
                      as int,
            stat: null == stat
                ? _value.stat
                : stat // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonStatSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get stat {
    return $NamedApiResourceCopyWith<$Res>(_value.stat, (value) {
      return _then(_value.copyWith(stat: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonStatSlotModelImplCopyWith<$Res>
    implements $PokemonStatSlotModelCopyWith<$Res> {
  factory _$$PokemonStatSlotModelImplCopyWith(
    _$PokemonStatSlotModelImpl value,
    $Res Function(_$PokemonStatSlotModelImpl) then,
  ) = __$$PokemonStatSlotModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'base_stat') int baseStat,
    int effort,
    NamedApiResource stat,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get stat;
}

/// @nodoc
class __$$PokemonStatSlotModelImplCopyWithImpl<$Res>
    extends _$PokemonStatSlotModelCopyWithImpl<$Res, _$PokemonStatSlotModelImpl>
    implements _$$PokemonStatSlotModelImplCopyWith<$Res> {
  __$$PokemonStatSlotModelImplCopyWithImpl(
    _$PokemonStatSlotModelImpl _value,
    $Res Function(_$PokemonStatSlotModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonStatSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseStat = null,
    Object? effort = null,
    Object? stat = null,
  }) {
    return _then(
      _$PokemonStatSlotModelImpl(
        baseStat: null == baseStat
            ? _value.baseStat
            : baseStat // ignore: cast_nullable_to_non_nullable
                  as int,
        effort: null == effort
            ? _value.effort
            : effort // ignore: cast_nullable_to_non_nullable
                  as int,
        stat: null == stat
            ? _value.stat
            : stat // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonStatSlotModelImpl implements _PokemonStatSlotModel {
  const _$PokemonStatSlotModelImpl({
    @JsonKey(name: 'base_stat') required this.baseStat,
    required this.effort,
    required this.stat,
  });

  factory _$PokemonStatSlotModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonStatSlotModelImplFromJson(json);

  @override
  @JsonKey(name: 'base_stat')
  final int baseStat;
  @override
  final int effort;
  @override
  final NamedApiResource stat;

  @override
  String toString() {
    return 'PokemonStatSlotModel(baseStat: $baseStat, effort: $effort, stat: $stat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonStatSlotModelImpl &&
            (identical(other.baseStat, baseStat) ||
                other.baseStat == baseStat) &&
            (identical(other.effort, effort) || other.effort == effort) &&
            (identical(other.stat, stat) || other.stat == stat));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, baseStat, effort, stat);

  /// Create a copy of PokemonStatSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonStatSlotModelImplCopyWith<_$PokemonStatSlotModelImpl>
  get copyWith =>
      __$$PokemonStatSlotModelImplCopyWithImpl<_$PokemonStatSlotModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonStatSlotModelImplToJson(this);
  }
}

abstract class _PokemonStatSlotModel implements PokemonStatSlotModel {
  const factory _PokemonStatSlotModel({
    @JsonKey(name: 'base_stat') required final int baseStat,
    required final int effort,
    required final NamedApiResource stat,
  }) = _$PokemonStatSlotModelImpl;

  factory _PokemonStatSlotModel.fromJson(Map<String, dynamic> json) =
      _$PokemonStatSlotModelImpl.fromJson;

  @override
  @JsonKey(name: 'base_stat')
  int get baseStat;
  @override
  int get effort;
  @override
  NamedApiResource get stat;

  /// Create a copy of PokemonStatSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonStatSlotModelImplCopyWith<_$PokemonStatSlotModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PokemonMoveSlotModel _$PokemonMoveSlotModelFromJson(Map<String, dynamic> json) {
  return _PokemonMoveSlotModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonMoveSlotModel {
  NamedApiResource get move => throw _privateConstructorUsedError;
  @JsonKey(name: 'version_group_details')
  List<PokemonMoveVersionModel> get versionGroupDetails =>
      throw _privateConstructorUsedError;

  /// Serializes this PokemonMoveSlotModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonMoveSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonMoveSlotModelCopyWith<PokemonMoveSlotModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonMoveSlotModelCopyWith<$Res> {
  factory $PokemonMoveSlotModelCopyWith(
    PokemonMoveSlotModel value,
    $Res Function(PokemonMoveSlotModel) then,
  ) = _$PokemonMoveSlotModelCopyWithImpl<$Res, PokemonMoveSlotModel>;
  @useResult
  $Res call({
    NamedApiResource move,
    @JsonKey(name: 'version_group_details')
    List<PokemonMoveVersionModel> versionGroupDetails,
  });

  $NamedApiResourceCopyWith<$Res> get move;
}

/// @nodoc
class _$PokemonMoveSlotModelCopyWithImpl<
  $Res,
  $Val extends PokemonMoveSlotModel
>
    implements $PokemonMoveSlotModelCopyWith<$Res> {
  _$PokemonMoveSlotModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonMoveSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? move = null, Object? versionGroupDetails = null}) {
    return _then(
      _value.copyWith(
            move: null == move
                ? _value.move
                : move // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
            versionGroupDetails: null == versionGroupDetails
                ? _value.versionGroupDetails
                : versionGroupDetails // ignore: cast_nullable_to_non_nullable
                      as List<PokemonMoveVersionModel>,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonMoveSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get move {
    return $NamedApiResourceCopyWith<$Res>(_value.move, (value) {
      return _then(_value.copyWith(move: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonMoveSlotModelImplCopyWith<$Res>
    implements $PokemonMoveSlotModelCopyWith<$Res> {
  factory _$$PokemonMoveSlotModelImplCopyWith(
    _$PokemonMoveSlotModelImpl value,
    $Res Function(_$PokemonMoveSlotModelImpl) then,
  ) = __$$PokemonMoveSlotModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    NamedApiResource move,
    @JsonKey(name: 'version_group_details')
    List<PokemonMoveVersionModel> versionGroupDetails,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get move;
}

/// @nodoc
class __$$PokemonMoveSlotModelImplCopyWithImpl<$Res>
    extends _$PokemonMoveSlotModelCopyWithImpl<$Res, _$PokemonMoveSlotModelImpl>
    implements _$$PokemonMoveSlotModelImplCopyWith<$Res> {
  __$$PokemonMoveSlotModelImplCopyWithImpl(
    _$PokemonMoveSlotModelImpl _value,
    $Res Function(_$PokemonMoveSlotModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonMoveSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? move = null, Object? versionGroupDetails = null}) {
    return _then(
      _$PokemonMoveSlotModelImpl(
        move: null == move
            ? _value.move
            : move // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
        versionGroupDetails: null == versionGroupDetails
            ? _value._versionGroupDetails
            : versionGroupDetails // ignore: cast_nullable_to_non_nullable
                  as List<PokemonMoveVersionModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonMoveSlotModelImpl implements _PokemonMoveSlotModel {
  const _$PokemonMoveSlotModelImpl({
    required this.move,
    @JsonKey(name: 'version_group_details')
    final List<PokemonMoveVersionModel> versionGroupDetails = const [],
  }) : _versionGroupDetails = versionGroupDetails;

  factory _$PokemonMoveSlotModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonMoveSlotModelImplFromJson(json);

  @override
  final NamedApiResource move;
  final List<PokemonMoveVersionModel> _versionGroupDetails;
  @override
  @JsonKey(name: 'version_group_details')
  List<PokemonMoveVersionModel> get versionGroupDetails {
    if (_versionGroupDetails is EqualUnmodifiableListView)
      return _versionGroupDetails;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_versionGroupDetails);
  }

  @override
  String toString() {
    return 'PokemonMoveSlotModel(move: $move, versionGroupDetails: $versionGroupDetails)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonMoveSlotModelImpl &&
            (identical(other.move, move) || other.move == move) &&
            const DeepCollectionEquality().equals(
              other._versionGroupDetails,
              _versionGroupDetails,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    move,
    const DeepCollectionEquality().hash(_versionGroupDetails),
  );

  /// Create a copy of PokemonMoveSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonMoveSlotModelImplCopyWith<_$PokemonMoveSlotModelImpl>
  get copyWith =>
      __$$PokemonMoveSlotModelImplCopyWithImpl<_$PokemonMoveSlotModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonMoveSlotModelImplToJson(this);
  }
}

abstract class _PokemonMoveSlotModel implements PokemonMoveSlotModel {
  const factory _PokemonMoveSlotModel({
    required final NamedApiResource move,
    @JsonKey(name: 'version_group_details')
    final List<PokemonMoveVersionModel> versionGroupDetails,
  }) = _$PokemonMoveSlotModelImpl;

  factory _PokemonMoveSlotModel.fromJson(Map<String, dynamic> json) =
      _$PokemonMoveSlotModelImpl.fromJson;

  @override
  NamedApiResource get move;
  @override
  @JsonKey(name: 'version_group_details')
  List<PokemonMoveVersionModel> get versionGroupDetails;

  /// Create a copy of PokemonMoveSlotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonMoveSlotModelImplCopyWith<_$PokemonMoveSlotModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PokemonMoveVersionModel _$PokemonMoveVersionModelFromJson(
  Map<String, dynamic> json,
) {
  return _PokemonMoveVersionModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonMoveVersionModel {
  @JsonKey(name: 'level_learned_at')
  int get levelLearnedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'move_learn_method')
  NamedApiResource get moveLearnMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'version_group')
  NamedApiResource get versionGroup => throw _privateConstructorUsedError;

  /// Serializes this PokemonMoveVersionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonMoveVersionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonMoveVersionModelCopyWith<PokemonMoveVersionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonMoveVersionModelCopyWith<$Res> {
  factory $PokemonMoveVersionModelCopyWith(
    PokemonMoveVersionModel value,
    $Res Function(PokemonMoveVersionModel) then,
  ) = _$PokemonMoveVersionModelCopyWithImpl<$Res, PokemonMoveVersionModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'level_learned_at') int levelLearnedAt,
    @JsonKey(name: 'move_learn_method') NamedApiResource moveLearnMethod,
    @JsonKey(name: 'version_group') NamedApiResource versionGroup,
  });

  $NamedApiResourceCopyWith<$Res> get moveLearnMethod;
  $NamedApiResourceCopyWith<$Res> get versionGroup;
}

/// @nodoc
class _$PokemonMoveVersionModelCopyWithImpl<
  $Res,
  $Val extends PokemonMoveVersionModel
>
    implements $PokemonMoveVersionModelCopyWith<$Res> {
  _$PokemonMoveVersionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonMoveVersionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? levelLearnedAt = null,
    Object? moveLearnMethod = null,
    Object? versionGroup = null,
  }) {
    return _then(
      _value.copyWith(
            levelLearnedAt: null == levelLearnedAt
                ? _value.levelLearnedAt
                : levelLearnedAt // ignore: cast_nullable_to_non_nullable
                      as int,
            moveLearnMethod: null == moveLearnMethod
                ? _value.moveLearnMethod
                : moveLearnMethod // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
            versionGroup: null == versionGroup
                ? _value.versionGroup
                : versionGroup // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonMoveVersionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get moveLearnMethod {
    return $NamedApiResourceCopyWith<$Res>(_value.moveLearnMethod, (value) {
      return _then(_value.copyWith(moveLearnMethod: value) as $Val);
    });
  }

  /// Create a copy of PokemonMoveVersionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get versionGroup {
    return $NamedApiResourceCopyWith<$Res>(_value.versionGroup, (value) {
      return _then(_value.copyWith(versionGroup: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonMoveVersionModelImplCopyWith<$Res>
    implements $PokemonMoveVersionModelCopyWith<$Res> {
  factory _$$PokemonMoveVersionModelImplCopyWith(
    _$PokemonMoveVersionModelImpl value,
    $Res Function(_$PokemonMoveVersionModelImpl) then,
  ) = __$$PokemonMoveVersionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'level_learned_at') int levelLearnedAt,
    @JsonKey(name: 'move_learn_method') NamedApiResource moveLearnMethod,
    @JsonKey(name: 'version_group') NamedApiResource versionGroup,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get moveLearnMethod;
  @override
  $NamedApiResourceCopyWith<$Res> get versionGroup;
}

/// @nodoc
class __$$PokemonMoveVersionModelImplCopyWithImpl<$Res>
    extends
        _$PokemonMoveVersionModelCopyWithImpl<
          $Res,
          _$PokemonMoveVersionModelImpl
        >
    implements _$$PokemonMoveVersionModelImplCopyWith<$Res> {
  __$$PokemonMoveVersionModelImplCopyWithImpl(
    _$PokemonMoveVersionModelImpl _value,
    $Res Function(_$PokemonMoveVersionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonMoveVersionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? levelLearnedAt = null,
    Object? moveLearnMethod = null,
    Object? versionGroup = null,
  }) {
    return _then(
      _$PokemonMoveVersionModelImpl(
        levelLearnedAt: null == levelLearnedAt
            ? _value.levelLearnedAt
            : levelLearnedAt // ignore: cast_nullable_to_non_nullable
                  as int,
        moveLearnMethod: null == moveLearnMethod
            ? _value.moveLearnMethod
            : moveLearnMethod // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
        versionGroup: null == versionGroup
            ? _value.versionGroup
            : versionGroup // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonMoveVersionModelImpl implements _PokemonMoveVersionModel {
  const _$PokemonMoveVersionModelImpl({
    @JsonKey(name: 'level_learned_at') required this.levelLearnedAt,
    @JsonKey(name: 'move_learn_method') required this.moveLearnMethod,
    @JsonKey(name: 'version_group') required this.versionGroup,
  });

  factory _$PokemonMoveVersionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonMoveVersionModelImplFromJson(json);

  @override
  @JsonKey(name: 'level_learned_at')
  final int levelLearnedAt;
  @override
  @JsonKey(name: 'move_learn_method')
  final NamedApiResource moveLearnMethod;
  @override
  @JsonKey(name: 'version_group')
  final NamedApiResource versionGroup;

  @override
  String toString() {
    return 'PokemonMoveVersionModel(levelLearnedAt: $levelLearnedAt, moveLearnMethod: $moveLearnMethod, versionGroup: $versionGroup)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonMoveVersionModelImpl &&
            (identical(other.levelLearnedAt, levelLearnedAt) ||
                other.levelLearnedAt == levelLearnedAt) &&
            (identical(other.moveLearnMethod, moveLearnMethod) ||
                other.moveLearnMethod == moveLearnMethod) &&
            (identical(other.versionGroup, versionGroup) ||
                other.versionGroup == versionGroup));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, levelLearnedAt, moveLearnMethod, versionGroup);

  /// Create a copy of PokemonMoveVersionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonMoveVersionModelImplCopyWith<_$PokemonMoveVersionModelImpl>
  get copyWith =>
      __$$PokemonMoveVersionModelImplCopyWithImpl<
        _$PokemonMoveVersionModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonMoveVersionModelImplToJson(this);
  }
}

abstract class _PokemonMoveVersionModel implements PokemonMoveVersionModel {
  const factory _PokemonMoveVersionModel({
    @JsonKey(name: 'level_learned_at') required final int levelLearnedAt,
    @JsonKey(name: 'move_learn_method')
    required final NamedApiResource moveLearnMethod,
    @JsonKey(name: 'version_group')
    required final NamedApiResource versionGroup,
  }) = _$PokemonMoveVersionModelImpl;

  factory _PokemonMoveVersionModel.fromJson(Map<String, dynamic> json) =
      _$PokemonMoveVersionModelImpl.fromJson;

  @override
  @JsonKey(name: 'level_learned_at')
  int get levelLearnedAt;
  @override
  @JsonKey(name: 'move_learn_method')
  NamedApiResource get moveLearnMethod;
  @override
  @JsonKey(name: 'version_group')
  NamedApiResource get versionGroup;

  /// Create a copy of PokemonMoveVersionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonMoveVersionModelImplCopyWith<_$PokemonMoveVersionModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PokemonSpritesModel _$PokemonSpritesModelFromJson(Map<String, dynamic> json) {
  return _PokemonSpritesModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonSpritesModel {
  @JsonKey(name: 'front_default')
  String? get frontDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'back_default')
  String? get backDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'front_shiny')
  String? get frontShiny => throw _privateConstructorUsedError;
  @JsonKey(name: 'back_shiny')
  String? get backShiny => throw _privateConstructorUsedError;
  @JsonKey(name: 'front_female')
  String? get frontFemale => throw _privateConstructorUsedError;
  @JsonKey(name: 'back_female')
  String? get backFemale => throw _privateConstructorUsedError;
  @JsonKey(name: 'front_shiny_female')
  String? get frontShinyFemale => throw _privateConstructorUsedError;
  @JsonKey(name: 'back_shiny_female')
  String? get backShinyFemale => throw _privateConstructorUsedError;
  PokemonOtherSpritesModel? get other => throw _privateConstructorUsedError;

  /// Serializes this PokemonSpritesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonSpritesModelCopyWith<PokemonSpritesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonSpritesModelCopyWith<$Res> {
  factory $PokemonSpritesModelCopyWith(
    PokemonSpritesModel value,
    $Res Function(PokemonSpritesModel) then,
  ) = _$PokemonSpritesModelCopyWithImpl<$Res, PokemonSpritesModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'back_default') String? backDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
    @JsonKey(name: 'back_shiny') String? backShiny,
    @JsonKey(name: 'front_female') String? frontFemale,
    @JsonKey(name: 'back_female') String? backFemale,
    @JsonKey(name: 'front_shiny_female') String? frontShinyFemale,
    @JsonKey(name: 'back_shiny_female') String? backShinyFemale,
    PokemonOtherSpritesModel? other,
  });

  $PokemonOtherSpritesModelCopyWith<$Res>? get other;
}

/// @nodoc
class _$PokemonSpritesModelCopyWithImpl<$Res, $Val extends PokemonSpritesModel>
    implements $PokemonSpritesModelCopyWith<$Res> {
  _$PokemonSpritesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? backDefault = freezed,
    Object? frontShiny = freezed,
    Object? backShiny = freezed,
    Object? frontFemale = freezed,
    Object? backFemale = freezed,
    Object? frontShinyFemale = freezed,
    Object? backShinyFemale = freezed,
    Object? other = freezed,
  }) {
    return _then(
      _value.copyWith(
            frontDefault: freezed == frontDefault
                ? _value.frontDefault
                : frontDefault // ignore: cast_nullable_to_non_nullable
                      as String?,
            backDefault: freezed == backDefault
                ? _value.backDefault
                : backDefault // ignore: cast_nullable_to_non_nullable
                      as String?,
            frontShiny: freezed == frontShiny
                ? _value.frontShiny
                : frontShiny // ignore: cast_nullable_to_non_nullable
                      as String?,
            backShiny: freezed == backShiny
                ? _value.backShiny
                : backShiny // ignore: cast_nullable_to_non_nullable
                      as String?,
            frontFemale: freezed == frontFemale
                ? _value.frontFemale
                : frontFemale // ignore: cast_nullable_to_non_nullable
                      as String?,
            backFemale: freezed == backFemale
                ? _value.backFemale
                : backFemale // ignore: cast_nullable_to_non_nullable
                      as String?,
            frontShinyFemale: freezed == frontShinyFemale
                ? _value.frontShinyFemale
                : frontShinyFemale // ignore: cast_nullable_to_non_nullable
                      as String?,
            backShinyFemale: freezed == backShinyFemale
                ? _value.backShinyFemale
                : backShinyFemale // ignore: cast_nullable_to_non_nullable
                      as String?,
            other: freezed == other
                ? _value.other
                : other // ignore: cast_nullable_to_non_nullable
                      as PokemonOtherSpritesModel?,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PokemonOtherSpritesModelCopyWith<$Res>? get other {
    if (_value.other == null) {
      return null;
    }

    return $PokemonOtherSpritesModelCopyWith<$Res>(_value.other!, (value) {
      return _then(_value.copyWith(other: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonSpritesModelImplCopyWith<$Res>
    implements $PokemonSpritesModelCopyWith<$Res> {
  factory _$$PokemonSpritesModelImplCopyWith(
    _$PokemonSpritesModelImpl value,
    $Res Function(_$PokemonSpritesModelImpl) then,
  ) = __$$PokemonSpritesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'back_default') String? backDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
    @JsonKey(name: 'back_shiny') String? backShiny,
    @JsonKey(name: 'front_female') String? frontFemale,
    @JsonKey(name: 'back_female') String? backFemale,
    @JsonKey(name: 'front_shiny_female') String? frontShinyFemale,
    @JsonKey(name: 'back_shiny_female') String? backShinyFemale,
    PokemonOtherSpritesModel? other,
  });

  @override
  $PokemonOtherSpritesModelCopyWith<$Res>? get other;
}

/// @nodoc
class __$$PokemonSpritesModelImplCopyWithImpl<$Res>
    extends _$PokemonSpritesModelCopyWithImpl<$Res, _$PokemonSpritesModelImpl>
    implements _$$PokemonSpritesModelImplCopyWith<$Res> {
  __$$PokemonSpritesModelImplCopyWithImpl(
    _$PokemonSpritesModelImpl _value,
    $Res Function(_$PokemonSpritesModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? backDefault = freezed,
    Object? frontShiny = freezed,
    Object? backShiny = freezed,
    Object? frontFemale = freezed,
    Object? backFemale = freezed,
    Object? frontShinyFemale = freezed,
    Object? backShinyFemale = freezed,
    Object? other = freezed,
  }) {
    return _then(
      _$PokemonSpritesModelImpl(
        frontDefault: freezed == frontDefault
            ? _value.frontDefault
            : frontDefault // ignore: cast_nullable_to_non_nullable
                  as String?,
        backDefault: freezed == backDefault
            ? _value.backDefault
            : backDefault // ignore: cast_nullable_to_non_nullable
                  as String?,
        frontShiny: freezed == frontShiny
            ? _value.frontShiny
            : frontShiny // ignore: cast_nullable_to_non_nullable
                  as String?,
        backShiny: freezed == backShiny
            ? _value.backShiny
            : backShiny // ignore: cast_nullable_to_non_nullable
                  as String?,
        frontFemale: freezed == frontFemale
            ? _value.frontFemale
            : frontFemale // ignore: cast_nullable_to_non_nullable
                  as String?,
        backFemale: freezed == backFemale
            ? _value.backFemale
            : backFemale // ignore: cast_nullable_to_non_nullable
                  as String?,
        frontShinyFemale: freezed == frontShinyFemale
            ? _value.frontShinyFemale
            : frontShinyFemale // ignore: cast_nullable_to_non_nullable
                  as String?,
        backShinyFemale: freezed == backShinyFemale
            ? _value.backShinyFemale
            : backShinyFemale // ignore: cast_nullable_to_non_nullable
                  as String?,
        other: freezed == other
            ? _value.other
            : other // ignore: cast_nullable_to_non_nullable
                  as PokemonOtherSpritesModel?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonSpritesModelImpl extends _PokemonSpritesModel {
  const _$PokemonSpritesModelImpl({
    @JsonKey(name: 'front_default') this.frontDefault,
    @JsonKey(name: 'back_default') this.backDefault,
    @JsonKey(name: 'front_shiny') this.frontShiny,
    @JsonKey(name: 'back_shiny') this.backShiny,
    @JsonKey(name: 'front_female') this.frontFemale,
    @JsonKey(name: 'back_female') this.backFemale,
    @JsonKey(name: 'front_shiny_female') this.frontShinyFemale,
    @JsonKey(name: 'back_shiny_female') this.backShinyFemale,
    this.other,
  }) : super._();

  factory _$PokemonSpritesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonSpritesModelImplFromJson(json);

  @override
  @JsonKey(name: 'front_default')
  final String? frontDefault;
  @override
  @JsonKey(name: 'back_default')
  final String? backDefault;
  @override
  @JsonKey(name: 'front_shiny')
  final String? frontShiny;
  @override
  @JsonKey(name: 'back_shiny')
  final String? backShiny;
  @override
  @JsonKey(name: 'front_female')
  final String? frontFemale;
  @override
  @JsonKey(name: 'back_female')
  final String? backFemale;
  @override
  @JsonKey(name: 'front_shiny_female')
  final String? frontShinyFemale;
  @override
  @JsonKey(name: 'back_shiny_female')
  final String? backShinyFemale;
  @override
  final PokemonOtherSpritesModel? other;

  @override
  String toString() {
    return 'PokemonSpritesModel(frontDefault: $frontDefault, backDefault: $backDefault, frontShiny: $frontShiny, backShiny: $backShiny, frontFemale: $frontFemale, backFemale: $backFemale, frontShinyFemale: $frontShinyFemale, backShinyFemale: $backShinyFemale, other: $other)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonSpritesModelImpl &&
            (identical(other.frontDefault, frontDefault) ||
                other.frontDefault == frontDefault) &&
            (identical(other.backDefault, backDefault) ||
                other.backDefault == backDefault) &&
            (identical(other.frontShiny, frontShiny) ||
                other.frontShiny == frontShiny) &&
            (identical(other.backShiny, backShiny) ||
                other.backShiny == backShiny) &&
            (identical(other.frontFemale, frontFemale) ||
                other.frontFemale == frontFemale) &&
            (identical(other.backFemale, backFemale) ||
                other.backFemale == backFemale) &&
            (identical(other.frontShinyFemale, frontShinyFemale) ||
                other.frontShinyFemale == frontShinyFemale) &&
            (identical(other.backShinyFemale, backShinyFemale) ||
                other.backShinyFemale == backShinyFemale) &&
            (identical(other.other, this.other) || other.other == this.other));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    frontDefault,
    backDefault,
    frontShiny,
    backShiny,
    frontFemale,
    backFemale,
    frontShinyFemale,
    backShinyFemale,
    other,
  );

  /// Create a copy of PokemonSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonSpritesModelImplCopyWith<_$PokemonSpritesModelImpl> get copyWith =>
      __$$PokemonSpritesModelImplCopyWithImpl<_$PokemonSpritesModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonSpritesModelImplToJson(this);
  }
}

abstract class _PokemonSpritesModel extends PokemonSpritesModel {
  const factory _PokemonSpritesModel({
    @JsonKey(name: 'front_default') final String? frontDefault,
    @JsonKey(name: 'back_default') final String? backDefault,
    @JsonKey(name: 'front_shiny') final String? frontShiny,
    @JsonKey(name: 'back_shiny') final String? backShiny,
    @JsonKey(name: 'front_female') final String? frontFemale,
    @JsonKey(name: 'back_female') final String? backFemale,
    @JsonKey(name: 'front_shiny_female') final String? frontShinyFemale,
    @JsonKey(name: 'back_shiny_female') final String? backShinyFemale,
    final PokemonOtherSpritesModel? other,
  }) = _$PokemonSpritesModelImpl;
  const _PokemonSpritesModel._() : super._();

  factory _PokemonSpritesModel.fromJson(Map<String, dynamic> json) =
      _$PokemonSpritesModelImpl.fromJson;

  @override
  @JsonKey(name: 'front_default')
  String? get frontDefault;
  @override
  @JsonKey(name: 'back_default')
  String? get backDefault;
  @override
  @JsonKey(name: 'front_shiny')
  String? get frontShiny;
  @override
  @JsonKey(name: 'back_shiny')
  String? get backShiny;
  @override
  @JsonKey(name: 'front_female')
  String? get frontFemale;
  @override
  @JsonKey(name: 'back_female')
  String? get backFemale;
  @override
  @JsonKey(name: 'front_shiny_female')
  String? get frontShinyFemale;
  @override
  @JsonKey(name: 'back_shiny_female')
  String? get backShinyFemale;
  @override
  PokemonOtherSpritesModel? get other;

  /// Create a copy of PokemonSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonSpritesModelImplCopyWith<_$PokemonSpritesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonOtherSpritesModel _$PokemonOtherSpritesModelFromJson(
  Map<String, dynamic> json,
) {
  return _PokemonOtherSpritesModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonOtherSpritesModel {
  @JsonKey(name: 'official-artwork')
  OfficialArtworkModel? get officialArtwork =>
      throw _privateConstructorUsedError;

  /// Serializes this PokemonOtherSpritesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonOtherSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonOtherSpritesModelCopyWith<PokemonOtherSpritesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonOtherSpritesModelCopyWith<$Res> {
  factory $PokemonOtherSpritesModelCopyWith(
    PokemonOtherSpritesModel value,
    $Res Function(PokemonOtherSpritesModel) then,
  ) = _$PokemonOtherSpritesModelCopyWithImpl<$Res, PokemonOtherSpritesModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'official-artwork') OfficialArtworkModel? officialArtwork,
  });

  $OfficialArtworkModelCopyWith<$Res>? get officialArtwork;
}

/// @nodoc
class _$PokemonOtherSpritesModelCopyWithImpl<
  $Res,
  $Val extends PokemonOtherSpritesModel
>
    implements $PokemonOtherSpritesModelCopyWith<$Res> {
  _$PokemonOtherSpritesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonOtherSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? officialArtwork = freezed}) {
    return _then(
      _value.copyWith(
            officialArtwork: freezed == officialArtwork
                ? _value.officialArtwork
                : officialArtwork // ignore: cast_nullable_to_non_nullable
                      as OfficialArtworkModel?,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonOtherSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OfficialArtworkModelCopyWith<$Res>? get officialArtwork {
    if (_value.officialArtwork == null) {
      return null;
    }

    return $OfficialArtworkModelCopyWith<$Res>(_value.officialArtwork!, (
      value,
    ) {
      return _then(_value.copyWith(officialArtwork: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonOtherSpritesModelImplCopyWith<$Res>
    implements $PokemonOtherSpritesModelCopyWith<$Res> {
  factory _$$PokemonOtherSpritesModelImplCopyWith(
    _$PokemonOtherSpritesModelImpl value,
    $Res Function(_$PokemonOtherSpritesModelImpl) then,
  ) = __$$PokemonOtherSpritesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'official-artwork') OfficialArtworkModel? officialArtwork,
  });

  @override
  $OfficialArtworkModelCopyWith<$Res>? get officialArtwork;
}

/// @nodoc
class __$$PokemonOtherSpritesModelImplCopyWithImpl<$Res>
    extends
        _$PokemonOtherSpritesModelCopyWithImpl<
          $Res,
          _$PokemonOtherSpritesModelImpl
        >
    implements _$$PokemonOtherSpritesModelImplCopyWith<$Res> {
  __$$PokemonOtherSpritesModelImplCopyWithImpl(
    _$PokemonOtherSpritesModelImpl _value,
    $Res Function(_$PokemonOtherSpritesModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonOtherSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? officialArtwork = freezed}) {
    return _then(
      _$PokemonOtherSpritesModelImpl(
        officialArtwork: freezed == officialArtwork
            ? _value.officialArtwork
            : officialArtwork // ignore: cast_nullable_to_non_nullable
                  as OfficialArtworkModel?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonOtherSpritesModelImpl implements _PokemonOtherSpritesModel {
  const _$PokemonOtherSpritesModelImpl({
    @JsonKey(name: 'official-artwork') this.officialArtwork,
  });

  factory _$PokemonOtherSpritesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonOtherSpritesModelImplFromJson(json);

  @override
  @JsonKey(name: 'official-artwork')
  final OfficialArtworkModel? officialArtwork;

  @override
  String toString() {
    return 'PokemonOtherSpritesModel(officialArtwork: $officialArtwork)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonOtherSpritesModelImpl &&
            (identical(other.officialArtwork, officialArtwork) ||
                other.officialArtwork == officialArtwork));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, officialArtwork);

  /// Create a copy of PokemonOtherSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonOtherSpritesModelImplCopyWith<_$PokemonOtherSpritesModelImpl>
  get copyWith =>
      __$$PokemonOtherSpritesModelImplCopyWithImpl<
        _$PokemonOtherSpritesModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonOtherSpritesModelImplToJson(this);
  }
}

abstract class _PokemonOtherSpritesModel implements PokemonOtherSpritesModel {
  const factory _PokemonOtherSpritesModel({
    @JsonKey(name: 'official-artwork')
    final OfficialArtworkModel? officialArtwork,
  }) = _$PokemonOtherSpritesModelImpl;

  factory _PokemonOtherSpritesModel.fromJson(Map<String, dynamic> json) =
      _$PokemonOtherSpritesModelImpl.fromJson;

  @override
  @JsonKey(name: 'official-artwork')
  OfficialArtworkModel? get officialArtwork;

  /// Create a copy of PokemonOtherSpritesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonOtherSpritesModelImplCopyWith<_$PokemonOtherSpritesModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

OfficialArtworkModel _$OfficialArtworkModelFromJson(Map<String, dynamic> json) {
  return _OfficialArtworkModel.fromJson(json);
}

/// @nodoc
mixin _$OfficialArtworkModel {
  @JsonKey(name: 'front_default')
  String? get frontDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'front_shiny')
  String? get frontShiny => throw _privateConstructorUsedError;

  /// Serializes this OfficialArtworkModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OfficialArtworkModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OfficialArtworkModelCopyWith<OfficialArtworkModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfficialArtworkModelCopyWith<$Res> {
  factory $OfficialArtworkModelCopyWith(
    OfficialArtworkModel value,
    $Res Function(OfficialArtworkModel) then,
  ) = _$OfficialArtworkModelCopyWithImpl<$Res, OfficialArtworkModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
  });
}

/// @nodoc
class _$OfficialArtworkModelCopyWithImpl<
  $Res,
  $Val extends OfficialArtworkModel
>
    implements $OfficialArtworkModelCopyWith<$Res> {
  _$OfficialArtworkModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OfficialArtworkModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? frontDefault = freezed, Object? frontShiny = freezed}) {
    return _then(
      _value.copyWith(
            frontDefault: freezed == frontDefault
                ? _value.frontDefault
                : frontDefault // ignore: cast_nullable_to_non_nullable
                      as String?,
            frontShiny: freezed == frontShiny
                ? _value.frontShiny
                : frontShiny // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OfficialArtworkModelImplCopyWith<$Res>
    implements $OfficialArtworkModelCopyWith<$Res> {
  factory _$$OfficialArtworkModelImplCopyWith(
    _$OfficialArtworkModelImpl value,
    $Res Function(_$OfficialArtworkModelImpl) then,
  ) = __$$OfficialArtworkModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
  });
}

/// @nodoc
class __$$OfficialArtworkModelImplCopyWithImpl<$Res>
    extends _$OfficialArtworkModelCopyWithImpl<$Res, _$OfficialArtworkModelImpl>
    implements _$$OfficialArtworkModelImplCopyWith<$Res> {
  __$$OfficialArtworkModelImplCopyWithImpl(
    _$OfficialArtworkModelImpl _value,
    $Res Function(_$OfficialArtworkModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OfficialArtworkModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? frontDefault = freezed, Object? frontShiny = freezed}) {
    return _then(
      _$OfficialArtworkModelImpl(
        frontDefault: freezed == frontDefault
            ? _value.frontDefault
            : frontDefault // ignore: cast_nullable_to_non_nullable
                  as String?,
        frontShiny: freezed == frontShiny
            ? _value.frontShiny
            : frontShiny // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OfficialArtworkModelImpl implements _OfficialArtworkModel {
  const _$OfficialArtworkModelImpl({
    @JsonKey(name: 'front_default') this.frontDefault,
    @JsonKey(name: 'front_shiny') this.frontShiny,
  });

  factory _$OfficialArtworkModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfficialArtworkModelImplFromJson(json);

  @override
  @JsonKey(name: 'front_default')
  final String? frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  final String? frontShiny;

  @override
  String toString() {
    return 'OfficialArtworkModel(frontDefault: $frontDefault, frontShiny: $frontShiny)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfficialArtworkModelImpl &&
            (identical(other.frontDefault, frontDefault) ||
                other.frontDefault == frontDefault) &&
            (identical(other.frontShiny, frontShiny) ||
                other.frontShiny == frontShiny));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, frontDefault, frontShiny);

  /// Create a copy of OfficialArtworkModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OfficialArtworkModelImplCopyWith<_$OfficialArtworkModelImpl>
  get copyWith =>
      __$$OfficialArtworkModelImplCopyWithImpl<_$OfficialArtworkModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$OfficialArtworkModelImplToJson(this);
  }
}

abstract class _OfficialArtworkModel implements OfficialArtworkModel {
  const factory _OfficialArtworkModel({
    @JsonKey(name: 'front_default') final String? frontDefault,
    @JsonKey(name: 'front_shiny') final String? frontShiny,
  }) = _$OfficialArtworkModelImpl;

  factory _OfficialArtworkModel.fromJson(Map<String, dynamic> json) =
      _$OfficialArtworkModelImpl.fromJson;

  @override
  @JsonKey(name: 'front_default')
  String? get frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  String? get frontShiny;

  /// Create a copy of OfficialArtworkModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OfficialArtworkModelImplCopyWith<_$OfficialArtworkModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
