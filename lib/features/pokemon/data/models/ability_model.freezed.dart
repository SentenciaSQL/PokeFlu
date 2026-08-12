// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ability_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AbilityModel _$AbilityModelFromJson(Map<String, dynamic> json) {
  return _AbilityModel.fromJson(json);
}

/// @nodoc
mixin _$AbilityModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'effect_entries')
  List<EffectEntryModel> get effectEntries =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'flavor_text_entries')
  List<AbilityFlavorModel> get flavorTextEntries =>
      throw _privateConstructorUsedError;

  /// Serializes this AbilityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AbilityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AbilityModelCopyWith<AbilityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AbilityModelCopyWith<$Res> {
  factory $AbilityModelCopyWith(
    AbilityModel value,
    $Res Function(AbilityModel) then,
  ) = _$AbilityModelCopyWithImpl<$Res, AbilityModel>;
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'effect_entries') List<EffectEntryModel> effectEntries,
    @JsonKey(name: 'flavor_text_entries')
    List<AbilityFlavorModel> flavorTextEntries,
  });
}

/// @nodoc
class _$AbilityModelCopyWithImpl<$Res, $Val extends AbilityModel>
    implements $AbilityModelCopyWith<$Res> {
  _$AbilityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AbilityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? effectEntries = null,
    Object? flavorTextEntries = null,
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
            effectEntries: null == effectEntries
                ? _value.effectEntries
                : effectEntries // ignore: cast_nullable_to_non_nullable
                      as List<EffectEntryModel>,
            flavorTextEntries: null == flavorTextEntries
                ? _value.flavorTextEntries
                : flavorTextEntries // ignore: cast_nullable_to_non_nullable
                      as List<AbilityFlavorModel>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AbilityModelImplCopyWith<$Res>
    implements $AbilityModelCopyWith<$Res> {
  factory _$$AbilityModelImplCopyWith(
    _$AbilityModelImpl value,
    $Res Function(_$AbilityModelImpl) then,
  ) = __$$AbilityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'effect_entries') List<EffectEntryModel> effectEntries,
    @JsonKey(name: 'flavor_text_entries')
    List<AbilityFlavorModel> flavorTextEntries,
  });
}

/// @nodoc
class __$$AbilityModelImplCopyWithImpl<$Res>
    extends _$AbilityModelCopyWithImpl<$Res, _$AbilityModelImpl>
    implements _$$AbilityModelImplCopyWith<$Res> {
  __$$AbilityModelImplCopyWithImpl(
    _$AbilityModelImpl _value,
    $Res Function(_$AbilityModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AbilityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? effectEntries = null,
    Object? flavorTextEntries = null,
  }) {
    return _then(
      _$AbilityModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        effectEntries: null == effectEntries
            ? _value._effectEntries
            : effectEntries // ignore: cast_nullable_to_non_nullable
                  as List<EffectEntryModel>,
        flavorTextEntries: null == flavorTextEntries
            ? _value._flavorTextEntries
            : flavorTextEntries // ignore: cast_nullable_to_non_nullable
                  as List<AbilityFlavorModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AbilityModelImpl extends _AbilityModel {
  const _$AbilityModelImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'effect_entries')
    final List<EffectEntryModel> effectEntries = const [],
    @JsonKey(name: 'flavor_text_entries')
    final List<AbilityFlavorModel> flavorTextEntries = const [],
  }) : _effectEntries = effectEntries,
       _flavorTextEntries = flavorTextEntries,
       super._();

  factory _$AbilityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AbilityModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  final List<EffectEntryModel> _effectEntries;
  @override
  @JsonKey(name: 'effect_entries')
  List<EffectEntryModel> get effectEntries {
    if (_effectEntries is EqualUnmodifiableListView) return _effectEntries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_effectEntries);
  }

  final List<AbilityFlavorModel> _flavorTextEntries;
  @override
  @JsonKey(name: 'flavor_text_entries')
  List<AbilityFlavorModel> get flavorTextEntries {
    if (_flavorTextEntries is EqualUnmodifiableListView)
      return _flavorTextEntries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_flavorTextEntries);
  }

  @override
  String toString() {
    return 'AbilityModel(id: $id, name: $name, effectEntries: $effectEntries, flavorTextEntries: $flavorTextEntries)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AbilityModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(
              other._effectEntries,
              _effectEntries,
            ) &&
            const DeepCollectionEquality().equals(
              other._flavorTextEntries,
              _flavorTextEntries,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    const DeepCollectionEquality().hash(_effectEntries),
    const DeepCollectionEquality().hash(_flavorTextEntries),
  );

  /// Create a copy of AbilityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AbilityModelImplCopyWith<_$AbilityModelImpl> get copyWith =>
      __$$AbilityModelImplCopyWithImpl<_$AbilityModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AbilityModelImplToJson(this);
  }
}

abstract class _AbilityModel extends AbilityModel {
  const factory _AbilityModel({
    required final int id,
    required final String name,
    @JsonKey(name: 'effect_entries') final List<EffectEntryModel> effectEntries,
    @JsonKey(name: 'flavor_text_entries')
    final List<AbilityFlavorModel> flavorTextEntries,
  }) = _$AbilityModelImpl;
  const _AbilityModel._() : super._();

  factory _AbilityModel.fromJson(Map<String, dynamic> json) =
      _$AbilityModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'effect_entries')
  List<EffectEntryModel> get effectEntries;
  @override
  @JsonKey(name: 'flavor_text_entries')
  List<AbilityFlavorModel> get flavorTextEntries;

  /// Create a copy of AbilityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AbilityModelImplCopyWith<_$AbilityModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EffectEntryModel _$EffectEntryModelFromJson(Map<String, dynamic> json) {
  return _EffectEntryModel.fromJson(json);
}

/// @nodoc
mixin _$EffectEntryModel {
  String get effect => throw _privateConstructorUsedError;
  @JsonKey(name: 'short_effect')
  String? get shortEffect => throw _privateConstructorUsedError;
  NamedApiResource get language => throw _privateConstructorUsedError;

  /// Serializes this EffectEntryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EffectEntryModelCopyWith<EffectEntryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EffectEntryModelCopyWith<$Res> {
  factory $EffectEntryModelCopyWith(
    EffectEntryModel value,
    $Res Function(EffectEntryModel) then,
  ) = _$EffectEntryModelCopyWithImpl<$Res, EffectEntryModel>;
  @useResult
  $Res call({
    String effect,
    @JsonKey(name: 'short_effect') String? shortEffect,
    NamedApiResource language,
  });

  $NamedApiResourceCopyWith<$Res> get language;
}

/// @nodoc
class _$EffectEntryModelCopyWithImpl<$Res, $Val extends EffectEntryModel>
    implements $EffectEntryModelCopyWith<$Res> {
  _$EffectEntryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? effect = null,
    Object? shortEffect = freezed,
    Object? language = null,
  }) {
    return _then(
      _value.copyWith(
            effect: null == effect
                ? _value.effect
                : effect // ignore: cast_nullable_to_non_nullable
                      as String,
            shortEffect: freezed == shortEffect
                ? _value.shortEffect
                : shortEffect // ignore: cast_nullable_to_non_nullable
                      as String?,
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
          )
          as $Val,
    );
  }

  /// Create a copy of EffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get language {
    return $NamedApiResourceCopyWith<$Res>(_value.language, (value) {
      return _then(_value.copyWith(language: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EffectEntryModelImplCopyWith<$Res>
    implements $EffectEntryModelCopyWith<$Res> {
  factory _$$EffectEntryModelImplCopyWith(
    _$EffectEntryModelImpl value,
    $Res Function(_$EffectEntryModelImpl) then,
  ) = __$$EffectEntryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String effect,
    @JsonKey(name: 'short_effect') String? shortEffect,
    NamedApiResource language,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get language;
}

/// @nodoc
class __$$EffectEntryModelImplCopyWithImpl<$Res>
    extends _$EffectEntryModelCopyWithImpl<$Res, _$EffectEntryModelImpl>
    implements _$$EffectEntryModelImplCopyWith<$Res> {
  __$$EffectEntryModelImplCopyWithImpl(
    _$EffectEntryModelImpl _value,
    $Res Function(_$EffectEntryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? effect = null,
    Object? shortEffect = freezed,
    Object? language = null,
  }) {
    return _then(
      _$EffectEntryModelImpl(
        effect: null == effect
            ? _value.effect
            : effect // ignore: cast_nullable_to_non_nullable
                  as String,
        shortEffect: freezed == shortEffect
            ? _value.shortEffect
            : shortEffect // ignore: cast_nullable_to_non_nullable
                  as String?,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EffectEntryModelImpl implements _EffectEntryModel {
  const _$EffectEntryModelImpl({
    required this.effect,
    @JsonKey(name: 'short_effect') this.shortEffect,
    required this.language,
  });

  factory _$EffectEntryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EffectEntryModelImplFromJson(json);

  @override
  final String effect;
  @override
  @JsonKey(name: 'short_effect')
  final String? shortEffect;
  @override
  final NamedApiResource language;

  @override
  String toString() {
    return 'EffectEntryModel(effect: $effect, shortEffect: $shortEffect, language: $language)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EffectEntryModelImpl &&
            (identical(other.effect, effect) || other.effect == effect) &&
            (identical(other.shortEffect, shortEffect) ||
                other.shortEffect == shortEffect) &&
            (identical(other.language, language) ||
                other.language == language));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, effect, shortEffect, language);

  /// Create a copy of EffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EffectEntryModelImplCopyWith<_$EffectEntryModelImpl> get copyWith =>
      __$$EffectEntryModelImplCopyWithImpl<_$EffectEntryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EffectEntryModelImplToJson(this);
  }
}

abstract class _EffectEntryModel implements EffectEntryModel {
  const factory _EffectEntryModel({
    required final String effect,
    @JsonKey(name: 'short_effect') final String? shortEffect,
    required final NamedApiResource language,
  }) = _$EffectEntryModelImpl;

  factory _EffectEntryModel.fromJson(Map<String, dynamic> json) =
      _$EffectEntryModelImpl.fromJson;

  @override
  String get effect;
  @override
  @JsonKey(name: 'short_effect')
  String? get shortEffect;
  @override
  NamedApiResource get language;

  /// Create a copy of EffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EffectEntryModelImplCopyWith<_$EffectEntryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AbilityFlavorModel _$AbilityFlavorModelFromJson(Map<String, dynamic> json) {
  return _AbilityFlavorModel.fromJson(json);
}

/// @nodoc
mixin _$AbilityFlavorModel {
  @JsonKey(name: 'flavor_text')
  String get flavorText => throw _privateConstructorUsedError;
  NamedApiResource get language => throw _privateConstructorUsedError;

  /// Serializes this AbilityFlavorModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AbilityFlavorModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AbilityFlavorModelCopyWith<AbilityFlavorModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AbilityFlavorModelCopyWith<$Res> {
  factory $AbilityFlavorModelCopyWith(
    AbilityFlavorModel value,
    $Res Function(AbilityFlavorModel) then,
  ) = _$AbilityFlavorModelCopyWithImpl<$Res, AbilityFlavorModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'flavor_text') String flavorText,
    NamedApiResource language,
  });

  $NamedApiResourceCopyWith<$Res> get language;
}

/// @nodoc
class _$AbilityFlavorModelCopyWithImpl<$Res, $Val extends AbilityFlavorModel>
    implements $AbilityFlavorModelCopyWith<$Res> {
  _$AbilityFlavorModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AbilityFlavorModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? flavorText = null, Object? language = null}) {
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
          )
          as $Val,
    );
  }

  /// Create a copy of AbilityFlavorModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get language {
    return $NamedApiResourceCopyWith<$Res>(_value.language, (value) {
      return _then(_value.copyWith(language: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AbilityFlavorModelImplCopyWith<$Res>
    implements $AbilityFlavorModelCopyWith<$Res> {
  factory _$$AbilityFlavorModelImplCopyWith(
    _$AbilityFlavorModelImpl value,
    $Res Function(_$AbilityFlavorModelImpl) then,
  ) = __$$AbilityFlavorModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'flavor_text') String flavorText,
    NamedApiResource language,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get language;
}

/// @nodoc
class __$$AbilityFlavorModelImplCopyWithImpl<$Res>
    extends _$AbilityFlavorModelCopyWithImpl<$Res, _$AbilityFlavorModelImpl>
    implements _$$AbilityFlavorModelImplCopyWith<$Res> {
  __$$AbilityFlavorModelImplCopyWithImpl(
    _$AbilityFlavorModelImpl _value,
    $Res Function(_$AbilityFlavorModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AbilityFlavorModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? flavorText = null, Object? language = null}) {
    return _then(
      _$AbilityFlavorModelImpl(
        flavorText: null == flavorText
            ? _value.flavorText
            : flavorText // ignore: cast_nullable_to_non_nullable
                  as String,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AbilityFlavorModelImpl implements _AbilityFlavorModel {
  const _$AbilityFlavorModelImpl({
    @JsonKey(name: 'flavor_text') required this.flavorText,
    required this.language,
  });

  factory _$AbilityFlavorModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AbilityFlavorModelImplFromJson(json);

  @override
  @JsonKey(name: 'flavor_text')
  final String flavorText;
  @override
  final NamedApiResource language;

  @override
  String toString() {
    return 'AbilityFlavorModel(flavorText: $flavorText, language: $language)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AbilityFlavorModelImpl &&
            (identical(other.flavorText, flavorText) ||
                other.flavorText == flavorText) &&
            (identical(other.language, language) ||
                other.language == language));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flavorText, language);

  /// Create a copy of AbilityFlavorModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AbilityFlavorModelImplCopyWith<_$AbilityFlavorModelImpl> get copyWith =>
      __$$AbilityFlavorModelImplCopyWithImpl<_$AbilityFlavorModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AbilityFlavorModelImplToJson(this);
  }
}

abstract class _AbilityFlavorModel implements AbilityFlavorModel {
  const factory _AbilityFlavorModel({
    @JsonKey(name: 'flavor_text') required final String flavorText,
    required final NamedApiResource language,
  }) = _$AbilityFlavorModelImpl;

  factory _AbilityFlavorModel.fromJson(Map<String, dynamic> json) =
      _$AbilityFlavorModelImpl.fromJson;

  @override
  @JsonKey(name: 'flavor_text')
  String get flavorText;
  @override
  NamedApiResource get language;

  /// Create a copy of AbilityFlavorModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AbilityFlavorModelImplCopyWith<_$AbilityFlavorModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
