// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_list_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

NamedApiResource _$NamedApiResourceFromJson(Map<String, dynamic> json) {
  return _NamedApiResource.fromJson(json);
}

/// @nodoc
mixin _$NamedApiResource {
  String get name => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  /// Serializes this NamedApiResource to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NamedApiResource
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NamedApiResourceCopyWith<NamedApiResource> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NamedApiResourceCopyWith<$Res> {
  factory $NamedApiResourceCopyWith(
    NamedApiResource value,
    $Res Function(NamedApiResource) then,
  ) = _$NamedApiResourceCopyWithImpl<$Res, NamedApiResource>;
  @useResult
  $Res call({String name, String url});
}

/// @nodoc
class _$NamedApiResourceCopyWithImpl<$Res, $Val extends NamedApiResource>
    implements $NamedApiResourceCopyWith<$Res> {
  _$NamedApiResourceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NamedApiResource
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? url = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$NamedApiResourceImplCopyWith<$Res>
    implements $NamedApiResourceCopyWith<$Res> {
  factory _$$NamedApiResourceImplCopyWith(
    _$NamedApiResourceImpl value,
    $Res Function(_$NamedApiResourceImpl) then,
  ) = __$$NamedApiResourceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String url});
}

/// @nodoc
class __$$NamedApiResourceImplCopyWithImpl<$Res>
    extends _$NamedApiResourceCopyWithImpl<$Res, _$NamedApiResourceImpl>
    implements _$$NamedApiResourceImplCopyWith<$Res> {
  __$$NamedApiResourceImplCopyWithImpl(
    _$NamedApiResourceImpl _value,
    $Res Function(_$NamedApiResourceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NamedApiResource
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? url = null}) {
    return _then(
      _$NamedApiResourceImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$NamedApiResourceImpl implements _NamedApiResource {
  const _$NamedApiResourceImpl({required this.name, required this.url});

  factory _$NamedApiResourceImpl.fromJson(Map<String, dynamic> json) =>
      _$$NamedApiResourceImplFromJson(json);

  @override
  final String name;
  @override
  final String url;

  @override
  String toString() {
    return 'NamedApiResource(name: $name, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NamedApiResourceImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, url);

  /// Create a copy of NamedApiResource
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NamedApiResourceImplCopyWith<_$NamedApiResourceImpl> get copyWith =>
      __$$NamedApiResourceImplCopyWithImpl<_$NamedApiResourceImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NamedApiResourceImplToJson(this);
  }
}

abstract class _NamedApiResource implements NamedApiResource {
  const factory _NamedApiResource({
    required final String name,
    required final String url,
  }) = _$NamedApiResourceImpl;

  factory _NamedApiResource.fromJson(Map<String, dynamic> json) =
      _$NamedApiResourceImpl.fromJson;

  @override
  String get name;
  @override
  String get url;

  /// Create a copy of NamedApiResource
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NamedApiResourceImplCopyWith<_$NamedApiResourceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonListResponseModel _$PokemonListResponseModelFromJson(
  Map<String, dynamic> json,
) {
  return _PokemonListResponseModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonListResponseModel {
  int get count => throw _privateConstructorUsedError;
  String? get next => throw _privateConstructorUsedError;
  String? get previous => throw _privateConstructorUsedError;
  List<NamedApiResource> get results => throw _privateConstructorUsedError;

  /// Serializes this PokemonListResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonListResponseModelCopyWith<PokemonListResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonListResponseModelCopyWith<$Res> {
  factory $PokemonListResponseModelCopyWith(
    PokemonListResponseModel value,
    $Res Function(PokemonListResponseModel) then,
  ) = _$PokemonListResponseModelCopyWithImpl<$Res, PokemonListResponseModel>;
  @useResult
  $Res call({
    int count,
    String? next,
    String? previous,
    List<NamedApiResource> results,
  });
}

/// @nodoc
class _$PokemonListResponseModelCopyWithImpl<
  $Res,
  $Val extends PokemonListResponseModel
>
    implements $PokemonListResponseModelCopyWith<$Res> {
  _$PokemonListResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? next = freezed,
    Object? previous = freezed,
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
            previous: freezed == previous
                ? _value.previous
                : previous // ignore: cast_nullable_to_non_nullable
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
abstract class _$$PokemonListResponseModelImplCopyWith<$Res>
    implements $PokemonListResponseModelCopyWith<$Res> {
  factory _$$PokemonListResponseModelImplCopyWith(
    _$PokemonListResponseModelImpl value,
    $Res Function(_$PokemonListResponseModelImpl) then,
  ) = __$$PokemonListResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int count,
    String? next,
    String? previous,
    List<NamedApiResource> results,
  });
}

/// @nodoc
class __$$PokemonListResponseModelImplCopyWithImpl<$Res>
    extends
        _$PokemonListResponseModelCopyWithImpl<
          $Res,
          _$PokemonListResponseModelImpl
        >
    implements _$$PokemonListResponseModelImplCopyWith<$Res> {
  __$$PokemonListResponseModelImplCopyWithImpl(
    _$PokemonListResponseModelImpl _value,
    $Res Function(_$PokemonListResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(
      _$PokemonListResponseModelImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        next: freezed == next
            ? _value.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        previous: freezed == previous
            ? _value.previous
            : previous // ignore: cast_nullable_to_non_nullable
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
class _$PokemonListResponseModelImpl implements _PokemonListResponseModel {
  const _$PokemonListResponseModelImpl({
    required this.count,
    this.next,
    this.previous,
    required final List<NamedApiResource> results,
  }) : _results = results;

  factory _$PokemonListResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonListResponseModelImplFromJson(json);

  @override
  final int count;
  @override
  final String? next;
  @override
  final String? previous;
  final List<NamedApiResource> _results;
  @override
  List<NamedApiResource> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'PokemonListResponseModel(count: $count, next: $next, previous: $previous, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonListResponseModelImpl &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.previous, previous) ||
                other.previous == previous) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    next,
    previous,
    const DeepCollectionEquality().hash(_results),
  );

  /// Create a copy of PokemonListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonListResponseModelImplCopyWith<_$PokemonListResponseModelImpl>
  get copyWith =>
      __$$PokemonListResponseModelImplCopyWithImpl<
        _$PokemonListResponseModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonListResponseModelImplToJson(this);
  }
}

abstract class _PokemonListResponseModel implements PokemonListResponseModel {
  const factory _PokemonListResponseModel({
    required final int count,
    final String? next,
    final String? previous,
    required final List<NamedApiResource> results,
  }) = _$PokemonListResponseModelImpl;

  factory _PokemonListResponseModel.fromJson(Map<String, dynamic> json) =
      _$PokemonListResponseModelImpl.fromJson;

  @override
  int get count;
  @override
  String? get next;
  @override
  String? get previous;
  @override
  List<NamedApiResource> get results;

  /// Create a copy of PokemonListResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonListResponseModelImplCopyWith<_$PokemonListResponseModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PokemonListItemModel _$PokemonListItemModelFromJson(Map<String, dynamic> json) {
  return _PokemonListItemModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonListItemModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get imageUrl => throw _privateConstructorUsedError;
  List<String> get types => throw _privateConstructorUsedError;
  String? get shinyImageUrl => throw _privateConstructorUsedError;

  /// Serializes this PokemonListItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonListItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonListItemModelCopyWith<PokemonListItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonListItemModelCopyWith<$Res> {
  factory $PokemonListItemModelCopyWith(
    PokemonListItemModel value,
    $Res Function(PokemonListItemModel) then,
  ) = _$PokemonListItemModelCopyWithImpl<$Res, PokemonListItemModel>;
  @useResult
  $Res call({
    int id,
    String name,
    String imageUrl,
    List<String> types,
    String? shinyImageUrl,
  });
}

/// @nodoc
class _$PokemonListItemModelCopyWithImpl<
  $Res,
  $Val extends PokemonListItemModel
>
    implements $PokemonListItemModelCopyWith<$Res> {
  _$PokemonListItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonListItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? imageUrl = null,
    Object? types = null,
    Object? shinyImageUrl = freezed,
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
            imageUrl: null == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            types: null == types
                ? _value.types
                : types // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            shinyImageUrl: freezed == shinyImageUrl
                ? _value.shinyImageUrl
                : shinyImageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PokemonListItemModelImplCopyWith<$Res>
    implements $PokemonListItemModelCopyWith<$Res> {
  factory _$$PokemonListItemModelImplCopyWith(
    _$PokemonListItemModelImpl value,
    $Res Function(_$PokemonListItemModelImpl) then,
  ) = __$$PokemonListItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    String imageUrl,
    List<String> types,
    String? shinyImageUrl,
  });
}

/// @nodoc
class __$$PokemonListItemModelImplCopyWithImpl<$Res>
    extends _$PokemonListItemModelCopyWithImpl<$Res, _$PokemonListItemModelImpl>
    implements _$$PokemonListItemModelImplCopyWith<$Res> {
  __$$PokemonListItemModelImplCopyWithImpl(
    _$PokemonListItemModelImpl _value,
    $Res Function(_$PokemonListItemModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonListItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? imageUrl = null,
    Object? types = null,
    Object? shinyImageUrl = freezed,
  }) {
    return _then(
      _$PokemonListItemModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        imageUrl: null == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        types: null == types
            ? _value._types
            : types // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        shinyImageUrl: freezed == shinyImageUrl
            ? _value.shinyImageUrl
            : shinyImageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonListItemModelImpl implements _PokemonListItemModel {
  const _$PokemonListItemModelImpl({
    required this.id,
    required this.name,
    required this.imageUrl,
    required final List<String> types,
    this.shinyImageUrl,
  }) : _types = types;

  factory _$PokemonListItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonListItemModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String imageUrl;
  final List<String> _types;
  @override
  List<String> get types {
    if (_types is EqualUnmodifiableListView) return _types;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_types);
  }

  @override
  final String? shinyImageUrl;

  @override
  String toString() {
    return 'PokemonListItemModel(id: $id, name: $name, imageUrl: $imageUrl, types: $types, shinyImageUrl: $shinyImageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonListItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._types, _types) &&
            (identical(other.shinyImageUrl, shinyImageUrl) ||
                other.shinyImageUrl == shinyImageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    imageUrl,
    const DeepCollectionEquality().hash(_types),
    shinyImageUrl,
  );

  /// Create a copy of PokemonListItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonListItemModelImplCopyWith<_$PokemonListItemModelImpl>
  get copyWith =>
      __$$PokemonListItemModelImplCopyWithImpl<_$PokemonListItemModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonListItemModelImplToJson(this);
  }
}

abstract class _PokemonListItemModel implements PokemonListItemModel {
  const factory _PokemonListItemModel({
    required final int id,
    required final String name,
    required final String imageUrl,
    required final List<String> types,
    final String? shinyImageUrl,
  }) = _$PokemonListItemModelImpl;

  factory _PokemonListItemModel.fromJson(Map<String, dynamic> json) =
      _$PokemonListItemModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get imageUrl;
  @override
  List<String> get types;
  @override
  String? get shinyImageUrl;

  /// Create a copy of PokemonListItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonListItemModelImplCopyWith<_$PokemonListItemModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
