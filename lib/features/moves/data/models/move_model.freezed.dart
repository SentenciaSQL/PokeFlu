// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'move_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MoveModel _$MoveModelFromJson(Map<String, dynamic> json) {
  return _MoveModel.fromJson(json);
}

/// @nodoc
mixin _$MoveModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int? get accuracy => throw _privateConstructorUsedError;
  int? get power => throw _privateConstructorUsedError;
  int? get pp => throw _privateConstructorUsedError;
  NamedApiResource get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'damage_class')
  NamedApiResource get damageClass => throw _privateConstructorUsedError;
  @JsonKey(name: 'effect_entries')
  List<MoveEffectEntryModel> get effectEntries =>
      throw _privateConstructorUsedError;

  /// Serializes this MoveModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MoveModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoveModelCopyWith<MoveModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoveModelCopyWith<$Res> {
  factory $MoveModelCopyWith(MoveModel value, $Res Function(MoveModel) then) =
      _$MoveModelCopyWithImpl<$Res, MoveModel>;
  @useResult
  $Res call({
    int id,
    String name,
    int? accuracy,
    int? power,
    int? pp,
    NamedApiResource type,
    @JsonKey(name: 'damage_class') NamedApiResource damageClass,
    @JsonKey(name: 'effect_entries') List<MoveEffectEntryModel> effectEntries,
  });

  $NamedApiResourceCopyWith<$Res> get type;
  $NamedApiResourceCopyWith<$Res> get damageClass;
}

/// @nodoc
class _$MoveModelCopyWithImpl<$Res, $Val extends MoveModel>
    implements $MoveModelCopyWith<$Res> {
  _$MoveModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoveModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? accuracy = freezed,
    Object? power = freezed,
    Object? pp = freezed,
    Object? type = null,
    Object? damageClass = null,
    Object? effectEntries = null,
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
            accuracy: freezed == accuracy
                ? _value.accuracy
                : accuracy // ignore: cast_nullable_to_non_nullable
                      as int?,
            power: freezed == power
                ? _value.power
                : power // ignore: cast_nullable_to_non_nullable
                      as int?,
            pp: freezed == pp
                ? _value.pp
                : pp // ignore: cast_nullable_to_non_nullable
                      as int?,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
            damageClass: null == damageClass
                ? _value.damageClass
                : damageClass // ignore: cast_nullable_to_non_nullable
                      as NamedApiResource,
            effectEntries: null == effectEntries
                ? _value.effectEntries
                : effectEntries // ignore: cast_nullable_to_non_nullable
                      as List<MoveEffectEntryModel>,
          )
          as $Val,
    );
  }

  /// Create a copy of MoveModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get type {
    return $NamedApiResourceCopyWith<$Res>(_value.type, (value) {
      return _then(_value.copyWith(type: value) as $Val);
    });
  }

  /// Create a copy of MoveModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedApiResourceCopyWith<$Res> get damageClass {
    return $NamedApiResourceCopyWith<$Res>(_value.damageClass, (value) {
      return _then(_value.copyWith(damageClass: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MoveModelImplCopyWith<$Res>
    implements $MoveModelCopyWith<$Res> {
  factory _$$MoveModelImplCopyWith(
    _$MoveModelImpl value,
    $Res Function(_$MoveModelImpl) then,
  ) = __$$MoveModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    int? accuracy,
    int? power,
    int? pp,
    NamedApiResource type,
    @JsonKey(name: 'damage_class') NamedApiResource damageClass,
    @JsonKey(name: 'effect_entries') List<MoveEffectEntryModel> effectEntries,
  });

  @override
  $NamedApiResourceCopyWith<$Res> get type;
  @override
  $NamedApiResourceCopyWith<$Res> get damageClass;
}

/// @nodoc
class __$$MoveModelImplCopyWithImpl<$Res>
    extends _$MoveModelCopyWithImpl<$Res, _$MoveModelImpl>
    implements _$$MoveModelImplCopyWith<$Res> {
  __$$MoveModelImplCopyWithImpl(
    _$MoveModelImpl _value,
    $Res Function(_$MoveModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoveModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? accuracy = freezed,
    Object? power = freezed,
    Object? pp = freezed,
    Object? type = null,
    Object? damageClass = null,
    Object? effectEntries = null,
  }) {
    return _then(
      _$MoveModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        accuracy: freezed == accuracy
            ? _value.accuracy
            : accuracy // ignore: cast_nullable_to_non_nullable
                  as int?,
        power: freezed == power
            ? _value.power
            : power // ignore: cast_nullable_to_non_nullable
                  as int?,
        pp: freezed == pp
            ? _value.pp
            : pp // ignore: cast_nullable_to_non_nullable
                  as int?,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
        damageClass: null == damageClass
            ? _value.damageClass
            : damageClass // ignore: cast_nullable_to_non_nullable
                  as NamedApiResource,
        effectEntries: null == effectEntries
            ? _value._effectEntries
            : effectEntries // ignore: cast_nullable_to_non_nullable
                  as List<MoveEffectEntryModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MoveModelImpl extends _MoveModel {
  const _$MoveModelImpl({
    required this.id,
    required this.name,
    this.accuracy,
    this.power,
    this.pp,
    required this.type,
    @JsonKey(name: 'damage_class') required this.damageClass,
    @JsonKey(name: 'effect_entries')
    final List<MoveEffectEntryModel> effectEntries = const [],
  }) : _effectEntries = effectEntries,
       super._();

  factory _$MoveModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoveModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final int? accuracy;
  @override
  final int? power;
  @override
  final int? pp;
  @override
  final NamedApiResource type;
  @override
  @JsonKey(name: 'damage_class')
  final NamedApiResource damageClass;
  final List<MoveEffectEntryModel> _effectEntries;
  @override
  @JsonKey(name: 'effect_entries')
  List<MoveEffectEntryModel> get effectEntries {
    if (_effectEntries is EqualUnmodifiableListView) return _effectEntries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_effectEntries);
  }

  @override
  String toString() {
    return 'MoveModel(id: $id, name: $name, accuracy: $accuracy, power: $power, pp: $pp, type: $type, damageClass: $damageClass, effectEntries: $effectEntries)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoveModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy) &&
            (identical(other.power, power) || other.power == power) &&
            (identical(other.pp, pp) || other.pp == pp) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.damageClass, damageClass) ||
                other.damageClass == damageClass) &&
            const DeepCollectionEquality().equals(
              other._effectEntries,
              _effectEntries,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    accuracy,
    power,
    pp,
    type,
    damageClass,
    const DeepCollectionEquality().hash(_effectEntries),
  );

  /// Create a copy of MoveModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoveModelImplCopyWith<_$MoveModelImpl> get copyWith =>
      __$$MoveModelImplCopyWithImpl<_$MoveModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MoveModelImplToJson(this);
  }
}

abstract class _MoveModel extends MoveModel {
  const factory _MoveModel({
    required final int id,
    required final String name,
    final int? accuracy,
    final int? power,
    final int? pp,
    required final NamedApiResource type,
    @JsonKey(name: 'damage_class') required final NamedApiResource damageClass,
    @JsonKey(name: 'effect_entries')
    final List<MoveEffectEntryModel> effectEntries,
  }) = _$MoveModelImpl;
  const _MoveModel._() : super._();

  factory _MoveModel.fromJson(Map<String, dynamic> json) =
      _$MoveModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  int? get accuracy;
  @override
  int? get power;
  @override
  int? get pp;
  @override
  NamedApiResource get type;
  @override
  @JsonKey(name: 'damage_class')
  NamedApiResource get damageClass;
  @override
  @JsonKey(name: 'effect_entries')
  List<MoveEffectEntryModel> get effectEntries;

  /// Create a copy of MoveModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoveModelImplCopyWith<_$MoveModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MoveEffectEntryModel _$MoveEffectEntryModelFromJson(Map<String, dynamic> json) {
  return _MoveEffectEntryModel.fromJson(json);
}

/// @nodoc
mixin _$MoveEffectEntryModel {
  String get effect => throw _privateConstructorUsedError;
  @JsonKey(name: 'short_effect')
  String? get shortEffect => throw _privateConstructorUsedError;
  NamedApiResource get language => throw _privateConstructorUsedError;

  /// Serializes this MoveEffectEntryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MoveEffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoveEffectEntryModelCopyWith<MoveEffectEntryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoveEffectEntryModelCopyWith<$Res> {
  factory $MoveEffectEntryModelCopyWith(
    MoveEffectEntryModel value,
    $Res Function(MoveEffectEntryModel) then,
  ) = _$MoveEffectEntryModelCopyWithImpl<$Res, MoveEffectEntryModel>;
  @useResult
  $Res call({
    String effect,
    @JsonKey(name: 'short_effect') String? shortEffect,
    NamedApiResource language,
  });

  $NamedApiResourceCopyWith<$Res> get language;
}

/// @nodoc
class _$MoveEffectEntryModelCopyWithImpl<
  $Res,
  $Val extends MoveEffectEntryModel
>
    implements $MoveEffectEntryModelCopyWith<$Res> {
  _$MoveEffectEntryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoveEffectEntryModel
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

  /// Create a copy of MoveEffectEntryModel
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
abstract class _$$MoveEffectEntryModelImplCopyWith<$Res>
    implements $MoveEffectEntryModelCopyWith<$Res> {
  factory _$$MoveEffectEntryModelImplCopyWith(
    _$MoveEffectEntryModelImpl value,
    $Res Function(_$MoveEffectEntryModelImpl) then,
  ) = __$$MoveEffectEntryModelImplCopyWithImpl<$Res>;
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
class __$$MoveEffectEntryModelImplCopyWithImpl<$Res>
    extends _$MoveEffectEntryModelCopyWithImpl<$Res, _$MoveEffectEntryModelImpl>
    implements _$$MoveEffectEntryModelImplCopyWith<$Res> {
  __$$MoveEffectEntryModelImplCopyWithImpl(
    _$MoveEffectEntryModelImpl _value,
    $Res Function(_$MoveEffectEntryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoveEffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? effect = null,
    Object? shortEffect = freezed,
    Object? language = null,
  }) {
    return _then(
      _$MoveEffectEntryModelImpl(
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
class _$MoveEffectEntryModelImpl implements _MoveEffectEntryModel {
  const _$MoveEffectEntryModelImpl({
    required this.effect,
    @JsonKey(name: 'short_effect') this.shortEffect,
    required this.language,
  });

  factory _$MoveEffectEntryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoveEffectEntryModelImplFromJson(json);

  @override
  final String effect;
  @override
  @JsonKey(name: 'short_effect')
  final String? shortEffect;
  @override
  final NamedApiResource language;

  @override
  String toString() {
    return 'MoveEffectEntryModel(effect: $effect, shortEffect: $shortEffect, language: $language)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoveEffectEntryModelImpl &&
            (identical(other.effect, effect) || other.effect == effect) &&
            (identical(other.shortEffect, shortEffect) ||
                other.shortEffect == shortEffect) &&
            (identical(other.language, language) ||
                other.language == language));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, effect, shortEffect, language);

  /// Create a copy of MoveEffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoveEffectEntryModelImplCopyWith<_$MoveEffectEntryModelImpl>
  get copyWith =>
      __$$MoveEffectEntryModelImplCopyWithImpl<_$MoveEffectEntryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MoveEffectEntryModelImplToJson(this);
  }
}

abstract class _MoveEffectEntryModel implements MoveEffectEntryModel {
  const factory _MoveEffectEntryModel({
    required final String effect,
    @JsonKey(name: 'short_effect') final String? shortEffect,
    required final NamedApiResource language,
  }) = _$MoveEffectEntryModelImpl;

  factory _MoveEffectEntryModel.fromJson(Map<String, dynamic> json) =
      _$MoveEffectEntryModelImpl.fromJson;

  @override
  String get effect;
  @override
  @JsonKey(name: 'short_effect')
  String? get shortEffect;
  @override
  NamedApiResource get language;

  /// Create a copy of MoveEffectEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoveEffectEntryModelImplCopyWith<_$MoveEffectEntryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

MoveListResponseModel _$MoveListResponseModelFromJson(
  Map<String, dynamic> json,
) {
  return _MoveListResponseModel.fromJson(json);
}

/// @nodoc
mixin _$MoveListResponseModel {
  int get count => throw _privateConstructorUsedError;
  String? get next => throw _privateConstructorUsedError;
  List<NamedApiResource> get results => throw _privateConstructorUsedError;

  /// Serializes this MoveListResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MoveListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoveListResponseModelCopyWith<MoveListResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoveListResponseModelCopyWith<$Res> {
  factory $MoveListResponseModelCopyWith(
    MoveListResponseModel value,
    $Res Function(MoveListResponseModel) then,
  ) = _$MoveListResponseModelCopyWithImpl<$Res, MoveListResponseModel>;
  @useResult
  $Res call({int count, String? next, List<NamedApiResource> results});
}

/// @nodoc
class _$MoveListResponseModelCopyWithImpl<
  $Res,
  $Val extends MoveListResponseModel
>
    implements $MoveListResponseModelCopyWith<$Res> {
  _$MoveListResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoveListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? next = freezed,
    Object? results = null,
  }) {
    return _then(
      _value.copyWith(
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            next: freezed == next
                ? _value.next
                : next // ignore: cast_nullable_to_non_nullable
                      as String?,
            results: null == results
                ? _value.results
                : results // ignore: cast_nullable_to_non_nullable
                      as List<NamedApiResource>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MoveListResponseModelImplCopyWith<$Res>
    implements $MoveListResponseModelCopyWith<$Res> {
  factory _$$MoveListResponseModelImplCopyWith(
    _$MoveListResponseModelImpl value,
    $Res Function(_$MoveListResponseModelImpl) then,
  ) = __$$MoveListResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int count, String? next, List<NamedApiResource> results});
}

/// @nodoc
class __$$MoveListResponseModelImplCopyWithImpl<$Res>
    extends
        _$MoveListResponseModelCopyWithImpl<$Res, _$MoveListResponseModelImpl>
    implements _$$MoveListResponseModelImplCopyWith<$Res> {
  __$$MoveListResponseModelImplCopyWithImpl(
    _$MoveListResponseModelImpl _value,
    $Res Function(_$MoveListResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoveListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? next = freezed,
    Object? results = null,
  }) {
    return _then(
      _$MoveListResponseModelImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        next: freezed == next
            ? _value.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        results: null == results
            ? _value._results
            : results // ignore: cast_nullable_to_non_nullable
                  as List<NamedApiResource>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MoveListResponseModelImpl implements _MoveListResponseModel {
  const _$MoveListResponseModelImpl({
    required this.count,
    this.next,
    required final List<NamedApiResource> results,
  }) : _results = results;

  factory _$MoveListResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoveListResponseModelImplFromJson(json);

  @override
  final int count;
  @override
  final String? next;
  final List<NamedApiResource> _results;
  @override
  List<NamedApiResource> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'MoveListResponseModel(count: $count, next: $next, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoveListResponseModelImpl &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.next, next) || other.next == next) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    next,
    const DeepCollectionEquality().hash(_results),
  );

  /// Create a copy of MoveListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoveListResponseModelImplCopyWith<_$MoveListResponseModelImpl>
  get copyWith =>
      __$$MoveListResponseModelImplCopyWithImpl<_$MoveListResponseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MoveListResponseModelImplToJson(this);
  }
}

abstract class _MoveListResponseModel implements MoveListResponseModel {
  const factory _MoveListResponseModel({
    required final int count,
    final String? next,
    required final List<NamedApiResource> results,
  }) = _$MoveListResponseModelImpl;

  factory _MoveListResponseModel.fromJson(Map<String, dynamic> json) =
      _$MoveListResponseModelImpl.fromJson;

  @override
  int get count;
  @override
  String? get next;
  @override
  List<NamedApiResource> get results;

  /// Create a copy of MoveListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoveListResponseModelImplCopyWith<_$MoveListResponseModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
