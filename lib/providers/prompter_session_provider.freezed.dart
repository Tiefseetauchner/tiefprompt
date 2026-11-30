// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prompter_session_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PrompterState {

 TiefPromptSessionUrl? get sessionUrl;
/// Create a copy of PrompterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrompterStateCopyWith<PrompterState> get copyWith => _$PrompterStateCopyWithImpl<PrompterState>(this as PrompterState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PrompterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrompterState&&(identical(other.sessionUrl, _this.sessionUrl) || other.sessionUrl == _this.sessionUrl));
}


@override
int get hashCode {
  final _this = this as PrompterState;
  return Object.hash(runtimeType,_this.sessionUrl);
}

@override
String toString() {
  final _this = this as PrompterState;
  return 'PrompterState(sessionUrl: ${_this.sessionUrl})';
}


}

/// @nodoc
abstract mixin class $PrompterStateCopyWith<$Res>  {
  factory $PrompterStateCopyWith(PrompterState value, $Res Function(PrompterState) _then) = _$PrompterStateCopyWithImpl;
@useResult
$Res call({
 TiefPromptSessionUrl? sessionUrl
});




}
/// @nodoc
class _$PrompterStateCopyWithImpl<$Res>
    implements $PrompterStateCopyWith<$Res> {
  _$PrompterStateCopyWithImpl(this._self, this._then);

  final PrompterState _self;
  final $Res Function(PrompterState) _then;

/// Create a copy of PrompterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionUrl = freezed,}) {
  return _then(PrompterState(
sessionUrl: freezed == sessionUrl ? _self.sessionUrl : sessionUrl // ignore: cast_nullable_to_non_nullable
as TiefPromptSessionUrl?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrompterState].
extension PrompterStatePatterns on PrompterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrompterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrompterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrompterState value)  $default,){
final _that = this;
switch (_that) {
case _PrompterState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrompterState value)?  $default,){
final _that = this;
switch (_that) {
case _PrompterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TiefPromptSessionUrl? sessionUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrompterState() when $default != null:
return $default(_that.sessionUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TiefPromptSessionUrl? sessionUrl)  $default,) {final _that = this;
switch (_that) {
case _PrompterState():
return $default(_that.sessionUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TiefPromptSessionUrl? sessionUrl)?  $default,) {final _that = this;
switch (_that) {
case _PrompterState() when $default != null:
return $default(_that.sessionUrl);case _:
  return null;

}
}

}

/// @nodoc


class _PrompterState implements PrompterState {
  const _PrompterState({this.sessionUrl});
  

@override final  TiefPromptSessionUrl? sessionUrl;

/// Create a copy of PrompterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrompterStateCopyWith<_PrompterState> get copyWith => __$PrompterStateCopyWithImpl<_PrompterState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrompterState&&(identical(other.sessionUrl, sessionUrl) || other.sessionUrl == sessionUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionUrl);
}

@override
String toString() {
    return 'PrompterState(sessionUrl: $sessionUrl)';
}


}

/// @nodoc
abstract mixin class _$PrompterStateCopyWith<$Res> implements $PrompterStateCopyWith<$Res> {
  factory _$PrompterStateCopyWith(_PrompterState value, $Res Function(_PrompterState) _then) = __$PrompterStateCopyWithImpl;
@override @useResult
$Res call({
 TiefPromptSessionUrl? sessionUrl
});




}
/// @nodoc
class __$PrompterStateCopyWithImpl<$Res>
    implements _$PrompterStateCopyWith<$Res> {
  __$PrompterStateCopyWithImpl(this._self, this._then);

  final _PrompterState _self;
  final $Res Function(_PrompterState) _then;

/// Create a copy of PrompterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionUrl = freezed,}) {
  return _then(_PrompterState(
sessionUrl: freezed == sessionUrl ? _self.sessionUrl : sessionUrl // ignore: cast_nullable_to_non_nullable
as TiefPromptSessionUrl?,
  ));
}


}

// dart format on
