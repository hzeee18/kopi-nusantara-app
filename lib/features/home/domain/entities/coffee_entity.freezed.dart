// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coffee_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CoffeeEntity {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;

  /// Create a copy of CoffeeEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoffeeEntityCopyWith<CoffeeEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoffeeEntityCopyWith<$Res> {
  factory $CoffeeEntityCopyWith(
    CoffeeEntity value,
    $Res Function(CoffeeEntity) then,
  ) = _$CoffeeEntityCopyWithImpl<$Res, CoffeeEntity>;
  @useResult
  $Res call({String id, String name, String category, String? imageUrl});
}

/// @nodoc
class _$CoffeeEntityCopyWithImpl<$Res, $Val extends CoffeeEntity>
    implements $CoffeeEntityCopyWith<$Res> {
  _$CoffeeEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoffeeEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? imageUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            category:
                null == category
                    ? _value.category
                    : category // ignore: cast_nullable_to_non_nullable
                        as String,
            imageUrl:
                freezed == imageUrl
                    ? _value.imageUrl
                    : imageUrl // ignore: cast_nullable_to_non_nullable
                        as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoffeeEntityImplCopyWith<$Res>
    implements $CoffeeEntityCopyWith<$Res> {
  factory _$$CoffeeEntityImplCopyWith(
    _$CoffeeEntityImpl value,
    $Res Function(_$CoffeeEntityImpl) then,
  ) = __$$CoffeeEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String category, String? imageUrl});
}

/// @nodoc
class __$$CoffeeEntityImplCopyWithImpl<$Res>
    extends _$CoffeeEntityCopyWithImpl<$Res, _$CoffeeEntityImpl>
    implements _$$CoffeeEntityImplCopyWith<$Res> {
  __$$CoffeeEntityImplCopyWithImpl(
    _$CoffeeEntityImpl _value,
    $Res Function(_$CoffeeEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoffeeEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? imageUrl = freezed,
  }) {
    return _then(
      _$CoffeeEntityImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        category:
            null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                    as String,
        imageUrl:
            freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                    as String?,
      ),
    );
  }
}

/// @nodoc

class _$CoffeeEntityImpl implements _CoffeeEntity {
  const _$CoffeeEntityImpl({
    required this.id,
    required this.name,
    required this.category,
    this.imageUrl,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final String category;
  @override
  final String? imageUrl;

  @override
  String toString() {
    return 'CoffeeEntity(id: $id, name: $name, category: $category, imageUrl: $imageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoffeeEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, category, imageUrl);

  /// Create a copy of CoffeeEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoffeeEntityImplCopyWith<_$CoffeeEntityImpl> get copyWith =>
      __$$CoffeeEntityImplCopyWithImpl<_$CoffeeEntityImpl>(this, _$identity);
}

abstract class _CoffeeEntity implements CoffeeEntity {
  const factory _CoffeeEntity({
    required final String id,
    required final String name,
    required final String category,
    final String? imageUrl,
  }) = _$CoffeeEntityImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  String get category;
  @override
  String? get imageUrl;

  /// Create a copy of CoffeeEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoffeeEntityImplCopyWith<_$CoffeeEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
