// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ingredient.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Ingredient {

  int? get id;

  int? get recipeId;

  String? get name;

  double? get amount;

  /// Create a copy of Ingredient
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $IngredientCopyWith<Ingredient> get copyWith =>
      _$IngredientCopyWithImpl<Ingredient>(this as Ingredient, _$identity);

  /// Serializes this Ingredient to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    final _this = this as Ingredient;
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Ingredient &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.recipeId, _this.recipeId) ||
                other.recipeId == _this.recipeId) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.amount, _this.amount) ||
                other.amount == _this.amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Ingredient;
    return Object.hash(
        runtimeType, _this.id, _this.recipeId, _this.name, _this.amount);
  }

  @override
  String toString() {
    final _this = this as Ingredient;
    return 'Ingredient(id: ${_this.id}, recipeId: ${_this
        .recipeId}, name: ${_this.name}, amount: ${_this.amount})';
  }


}

/// @nodoc
abstract mixin class $IngredientCopyWith<$Res> {
  factory $IngredientCopyWith(Ingredient value,
      $Res Function(Ingredient) _then) = _$IngredientCopyWithImpl;

  @useResult
  $Res call({
    int? id, int? recipeId, String? name, double? amount
  });


}

/// @nodoc
class _$IngredientCopyWithImpl<$Res>
    implements $IngredientCopyWith<$Res> {
  _$IngredientCopyWithImpl(this._self, this._then);

  final Ingredient _self;
  final $Res Function(Ingredient) _then;

  /// Create a copy of Ingredient
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? id = freezed, Object? recipeId = freezed, Object? name = freezed, Object? amount = freezed,}) {
    return _then(Ingredient(
      id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
      as int?,
      recipeId: freezed == recipeId
          ? _self.recipeId
          : recipeId // ignore: cast_nullable_to_non_nullable
      as int?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
      as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
      as double?,
    ));
  }

}


/// Adds pattern-matching-related methods to [Ingredient].
extension IngredientPatterns on Ingredient {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs TResult maybeMap

  <

  TResult

  extends

  Object?

  >

  (

  TResult Function( _Ingredient value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _Ingredient() when $default != null:
  return $default(_that);case _:
  return orElse();

  }
  }
  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Ingredient value) $default,){
  final _that = this;
  switch (_that) {
  case _Ingredient():
  return $default(_that);case _:
  throw StateError('Unexpected subclass');

  }
  }
  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Ingredient value)? $default,){
  final _that = this;
  switch (_that) {
  case _Ingredient() when $default != null:
  return $default(_that);case _:
  return null;

  }
  }
  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id, int? recipeId, String? name, double? amount)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _Ingredient() when $default != null:
  return $default(_that.id,_that.recipeId,_that.name,_that.amount);case _:
  return orElse();

  }
  }
  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id, int? recipeId, String? name, double? amount) $default,) {final _that = this;
  switch (_that) {
  case _Ingredient():
  return $default(_that.id,_that.recipeId,_that.name,_that.amount);case _:
  throw StateError('Unexpected subclass');

  }
  }
  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id, int? recipeId, String? name, double? amount)? $default,) {final _that = this;
  switch (_that) {
  case _Ingredient() when $default != null:
  return $default(_that.id,_that.recipeId,_that.name,_that.amount);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _Ingredient implements Ingredient {
  const _Ingredient({this.id, this.recipeId, this.name, this.amount});

  factory _Ingredient.fromJson(Map<String, dynamic> json) =>
      _$IngredientFromJson(json);

  @override final int? id;
  @override final int? recipeId;
  @override final String? name;
  @override final double? amount;

  /// Create a copy of Ingredient
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$IngredientCopyWith<_Ingredient> get copyWith =>
      __$IngredientCopyWithImpl<_Ingredient>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$IngredientToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Ingredient &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.recipeId, recipeId) ||
                other.recipeId == recipeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, id, recipeId, name, amount);
  }

  @override
  String toString() {
    return 'Ingredient(id: $id, recipeId: $recipeId, name: $name, amount: $amount)';
  }


}

/// @nodoc
abstract mixin class _$IngredientCopyWith<$Res>
    implements $IngredientCopyWith<$Res> {
  factory _$IngredientCopyWith(_Ingredient value,
      $Res Function(_Ingredient) _then) = __$IngredientCopyWithImpl;

  @override
  @useResult
  $Res call({
    int? id, int? recipeId, String? name, double? amount
  });


}

/// @nodoc
class __$IngredientCopyWithImpl<$Res>
    implements _$IngredientCopyWith<$Res> {
  __$IngredientCopyWithImpl(this._self, this._then);

  final _Ingredient _self;
  final $Res Function(_Ingredient) _then;

  /// Create a copy of Ingredient
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? id = freezed, Object? recipeId = freezed, Object? name = freezed, Object? amount = freezed,}) {
    return _then(_Ingredient(
      id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
      as int?,
      recipeId: freezed == recipeId
          ? _self.recipeId
          : recipeId // ignore: cast_nullable_to_non_nullable
      as int?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
      as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
      as double?,
    ));
  }


}

// dart format on
