// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GenerationModel _$GenerationModelFromJson(Map<String, dynamic> json) {
  return _GenerationModel.fromJson(json);
}

/// @nodoc
mixin _$GenerationModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'main_region')
  NamedApiResource? get mainRegion => throw _privateConstructorUsedError;
  @JsonKey(name: 'pokemon_species')
  List<NamedApiResource> get pokemonSpecies =>
      throw _privateConstructorUsedError;

  /// Serializes this GenerationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GenerationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GenerationModelCopyWith<GenerationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenerationModelCopyWith<$Res> {
  factory $GenerationModelCopyWith(
    GenerationModel value,
    $Res Function(GenerationModel) then,
  ) = _$GenerationModelCopyWithImpl<$Res, GenerationModel>;
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'main_region') NamedApiResource? mainRegion,
    @JsonKey(name: 'pokemon_species') List<NamedApiResource> pokemonSpecies,
  });

  $NamedApiResourceCopyWith<$Res>? get mainRegion;
}

/// @nodoc
class _$GenerationModelCopyWithImpl<$Res, $Val extends GenerationModel>
    implements $GenerationModelCopyWith<$Res> {
  _$GenerationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GenerationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? mainRegion = freezed,
    Object? pokemonSpecies = null,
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
            mainRegion: freezed == mainRegion
                ? _value.mainRegion
                : mainRegion // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource?,
            pokemonSpecies: null == pokemonSpecies
                ? _value.pokemonSpecies
                : pokemonSpecies // ignore: cast_nullable_to_non_nullable
                      as List<NamedApiResource>,
          )
          as $Val,
    );
  }

  /// Create a copy of GenerationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res>? get mainRegion {
    if (_value.mainRegion == null) {
      return null;
    }

    return $NamedApiResourceCopyWith<$Res>(_value.mainRegion!, (value) {
      return _then(_value.copyWith(mainRegion: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GenerationModelImplCopyWith<$Res>
    implements $GenerationModelCopyWith<$Res> {
  factory _$$GenerationModelImplCopyWith(
    _$GenerationModelImpl value,
    $Res Function(_$GenerationModelImpl) then,
  ) = __$$GenerationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'main_region') NamedApiResource? mainRegion,
    @JsonKey(name: 'pokemon_species') List<NamedApiResource> pokemonSpecies,
  });

  @override
  $NamedApiResourceCopyWith<$Res>? get mainRegion;
}

/// @nodoc
class __$$GenerationModelImplCopyWithImpl<$Res>
    extends _$GenerationModelCopyWithImpl<$Res, _$GenerationModelImpl>
    implements _$$GenerationModelImplCopyWith<$Res> {
  __$$GenerationModelImplCopyWithImpl(
    _$GenerationModelImpl _value,
    $Res Function(_$GenerationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GenerationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? mainRegion = freezed,
    Object? pokemonSpecies = null,
  }) {
    return _then(
      _$GenerationModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        mainRegion: freezed == mainRegion
            ? _value.mainRegion
            : mainRegion // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource?,
        pokemonSpecies: null == pokemonSpecies
            ? _value._pokemonSpecies
            : pokemonSpecies // ignore: cast_nullable_to_non_nullable
                  as List<NamedApiResource>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GenerationModelImpl extends _GenerationModel {
  const _$GenerationModelImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'main_region') this.mainRegion,
    @JsonKey(name: 'pokemon_species')
    final List<NamedApiResource> pokemonSpecies = const [],
  }) : _pokemonSpecies = pokemonSpecies,
       super._();

  factory _$GenerationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GenerationModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  @JsonKey(name: 'main_region')
  final NamedApiResource? mainRegion;
  final List<NamedApiResource> _pokemonSpecies;
  @override
  @JsonKey(name: 'pokemon_species')
  List<NamedApiResource> get pokemonSpecies {
    if (_pokemonSpecies is EqualUnmodifiableListView) return _pokemonSpecies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pokemonSpecies);
  }

  @override
  String toString() {
    return 'GenerationModel(id: $id, name: $name, mainRegion: $mainRegion, pokemonSpecies: $pokemonSpecies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenerationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.mainRegion, mainRegion) ||
                other.mainRegion == mainRegion) &&
            const DeepCollectionEquality().equals(
              other._pokemonSpecies,
              _pokemonSpecies,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    mainRegion,
    const DeepCollectionEquality().hash(_pokemonSpecies),
  );

  /// Create a copy of GenerationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenerationModelImplCopyWith<_$GenerationModelImpl> get copyWith =>
      __$$GenerationModelImplCopyWithImpl<_$GenerationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GenerationModelImplToJson(this);
  }
}

abstract class _GenerationModel extends GenerationModel {
  const factory _GenerationModel({
    required final int id,
    required final String name,
    @JsonKey(name: 'main_region') final NamedApiResource? mainRegion,
    @JsonKey(name: 'pokemon_species')
    final List<NamedApiResource> pokemonSpecies,
  }) = _$GenerationModelImpl;
  const _GenerationModel._() : super._();

  factory _GenerationModel.fromJson(Map<String, dynamic> json) =
      _$GenerationModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'main_region')
  NamedApiResource? get mainRegion;
  @override
  @JsonKey(name: 'pokemon_species')
  List<NamedApiResource> get pokemonSpecies;

  /// Create a copy of GenerationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenerationModelImplCopyWith<_$GenerationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
