// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsState {

@ThemeModeConverter() ThemeMode get themeMode;@ColorConverter() Color get appPrimaryColor; bool get useSystemColors;@ColorConverter() Color get prompterBackgroundColor;@ColorConverter() Color get prompterTextColor; int get keybindingsMapId; PrompterConfiguration get config;
/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsStateCopyWith<SettingsState> get copyWith => _$SettingsStateCopyWithImpl<SettingsState>(this as SettingsState, _$identity);

  /// Serializes this SettingsState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettingsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsState&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&const DeepCollectionEquality().equals(other.appPrimaryColor, _this.appPrimaryColor)&&(identical(other.useSystemColors, _this.useSystemColors) || other.useSystemColors == _this.useSystemColors)&&const DeepCollectionEquality().equals(other.prompterBackgroundColor, _this.prompterBackgroundColor)&&const DeepCollectionEquality().equals(other.prompterTextColor, _this.prompterTextColor)&&(identical(other.keybindingsMapId, _this.keybindingsMapId) || other.keybindingsMapId == _this.keybindingsMapId)&&(identical(other.config, _this.config) || other.config == _this.config));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettingsState;
  return Object.hash(runtimeType,_this.themeMode,const DeepCollectionEquality().hash(_this.appPrimaryColor),_this.useSystemColors,const DeepCollectionEquality().hash(_this.prompterBackgroundColor),const DeepCollectionEquality().hash(_this.prompterTextColor),_this.keybindingsMapId,_this.config);
}

@override
String toString() {
  final _this = this as SettingsState;
  return 'SettingsState(themeMode: ${_this.themeMode}, appPrimaryColor: ${_this.appPrimaryColor}, useSystemColors: ${_this.useSystemColors}, prompterBackgroundColor: ${_this.prompterBackgroundColor}, prompterTextColor: ${_this.prompterTextColor}, keybindingsMapId: ${_this.keybindingsMapId}, config: ${_this.config})';
}


}

/// @nodoc
abstract mixin class $SettingsStateCopyWith<$Res>  {
  factory $SettingsStateCopyWith(SettingsState value, $Res Function(SettingsState) _then) = _$SettingsStateCopyWithImpl;
@useResult
$Res call({
@ThemeModeConverter() ThemeMode themeMode,@ColorConverter() Color appPrimaryColor, bool useSystemColors,@ColorConverter() Color prompterBackgroundColor,@ColorConverter() Color prompterTextColor, int keybindingsMapId, PrompterConfiguration config
});


$PrompterConfigurationCopyWith<$Res> get config;

}
/// @nodoc
class _$SettingsStateCopyWithImpl<$Res>
    implements $SettingsStateCopyWith<$Res> {
  _$SettingsStateCopyWithImpl(this._self, this._then);

  final SettingsState _self;
  final $Res Function(SettingsState) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeMode = null,Object? appPrimaryColor = freezed,Object? useSystemColors = null,Object? prompterBackgroundColor = freezed,Object? prompterTextColor = freezed,Object? keybindingsMapId = null,Object? config = null,}) {
  return _then(SettingsState(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,appPrimaryColor: freezed == appPrimaryColor ? _self.appPrimaryColor : appPrimaryColor // ignore: cast_nullable_to_non_nullable
as Color,useSystemColors: null == useSystemColors ? _self.useSystemColors : useSystemColors // ignore: cast_nullable_to_non_nullable
as bool,prompterBackgroundColor: freezed == prompterBackgroundColor ? _self.prompterBackgroundColor : prompterBackgroundColor // ignore: cast_nullable_to_non_nullable
as Color,prompterTextColor: freezed == prompterTextColor ? _self.prompterTextColor : prompterTextColor // ignore: cast_nullable_to_non_nullable
as Color,keybindingsMapId: null == keybindingsMapId ? _self.keybindingsMapId : keybindingsMapId // ignore: cast_nullable_to_non_nullable
as int,config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as PrompterConfiguration,
  ));
}
/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrompterConfigurationCopyWith<$Res> get config {
  
  return $PrompterConfigurationCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [SettingsState].
extension SettingsStatePatterns on SettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsState value)  $default,){
final _that = this;
switch (_that) {
case _SettingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsState value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@ThemeModeConverter()  ThemeMode themeMode, @ColorConverter()  Color appPrimaryColor,  bool useSystemColors, @ColorConverter()  Color prompterBackgroundColor, @ColorConverter()  Color prompterTextColor,  int keybindingsMapId,  PrompterConfiguration config)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
return $default(_that.themeMode,_that.appPrimaryColor,_that.useSystemColors,_that.prompterBackgroundColor,_that.prompterTextColor,_that.keybindingsMapId,_that.config);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@ThemeModeConverter()  ThemeMode themeMode, @ColorConverter()  Color appPrimaryColor,  bool useSystemColors, @ColorConverter()  Color prompterBackgroundColor, @ColorConverter()  Color prompterTextColor,  int keybindingsMapId,  PrompterConfiguration config)  $default,) {final _that = this;
switch (_that) {
case _SettingsState():
return $default(_that.themeMode,_that.appPrimaryColor,_that.useSystemColors,_that.prompterBackgroundColor,_that.prompterTextColor,_that.keybindingsMapId,_that.config);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@ThemeModeConverter()  ThemeMode themeMode, @ColorConverter()  Color appPrimaryColor,  bool useSystemColors, @ColorConverter()  Color prompterBackgroundColor, @ColorConverter()  Color prompterTextColor,  int keybindingsMapId,  PrompterConfiguration config)?  $default,) {final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
return $default(_that.themeMode,_that.appPrimaryColor,_that.useSystemColors,_that.prompterBackgroundColor,_that.prompterTextColor,_that.keybindingsMapId,_that.config);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettingsState extends SettingsState {
   _SettingsState({@ThemeModeConverter() this.themeMode = ThemeMode.system, @ColorConverter() this.appPrimaryColor = kBrandTeal, this.useSystemColors = false, @ColorConverter() this.prompterBackgroundColor = Colors.black, @ColorConverter() this.prompterTextColor = Colors.white, this.keybindingsMapId = 0, this.config = const PrompterConfiguration()}): super._();
  factory _SettingsState.fromJson(Map<String, dynamic> json) => _$SettingsStateFromJson(json);

@override@JsonKey()@ThemeModeConverter() final  ThemeMode themeMode;
@override@JsonKey()@ColorConverter() final  Color appPrimaryColor;
@override@JsonKey() final  bool useSystemColors;
@override@JsonKey()@ColorConverter() final  Color prompterBackgroundColor;
@override@JsonKey()@ColorConverter() final  Color prompterTextColor;
@override@JsonKey() final  int keybindingsMapId;
@override@JsonKey() final  PrompterConfiguration config;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsStateCopyWith<_SettingsState> get copyWith => __$SettingsStateCopyWithImpl<_SettingsState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettingsStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsState&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&const DeepCollectionEquality().equals(other.appPrimaryColor, appPrimaryColor)&&(identical(other.useSystemColors, useSystemColors) || other.useSystemColors == useSystemColors)&&const DeepCollectionEquality().equals(other.prompterBackgroundColor, prompterBackgroundColor)&&const DeepCollectionEquality().equals(other.prompterTextColor, prompterTextColor)&&(identical(other.keybindingsMapId, keybindingsMapId) || other.keybindingsMapId == keybindingsMapId)&&(identical(other.config, config) || other.config == config));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,themeMode,const DeepCollectionEquality().hash(appPrimaryColor),useSystemColors,const DeepCollectionEquality().hash(prompterBackgroundColor),const DeepCollectionEquality().hash(prompterTextColor),keybindingsMapId,config);
}

@override
String toString() {
    return 'SettingsState(themeMode: $themeMode, appPrimaryColor: $appPrimaryColor, useSystemColors: $useSystemColors, prompterBackgroundColor: $prompterBackgroundColor, prompterTextColor: $prompterTextColor, keybindingsMapId: $keybindingsMapId, config: $config)';
}


}

/// @nodoc
abstract mixin class _$SettingsStateCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$SettingsStateCopyWith(_SettingsState value, $Res Function(_SettingsState) _then) = __$SettingsStateCopyWithImpl;
@override @useResult
$Res call({
@ThemeModeConverter() ThemeMode themeMode,@ColorConverter() Color appPrimaryColor, bool useSystemColors,@ColorConverter() Color prompterBackgroundColor,@ColorConverter() Color prompterTextColor, int keybindingsMapId, PrompterConfiguration config
});


@override $PrompterConfigurationCopyWith<$Res> get config;

}
/// @nodoc
class __$SettingsStateCopyWithImpl<$Res>
    implements _$SettingsStateCopyWith<$Res> {
  __$SettingsStateCopyWithImpl(this._self, this._then);

  final _SettingsState _self;
  final $Res Function(_SettingsState) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,Object? appPrimaryColor = freezed,Object? useSystemColors = null,Object? prompterBackgroundColor = freezed,Object? prompterTextColor = freezed,Object? keybindingsMapId = null,Object? config = null,}) {
  return _then(_SettingsState(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,appPrimaryColor: freezed == appPrimaryColor ? _self.appPrimaryColor : appPrimaryColor // ignore: cast_nullable_to_non_nullable
as Color,useSystemColors: null == useSystemColors ? _self.useSystemColors : useSystemColors // ignore: cast_nullable_to_non_nullable
as bool,prompterBackgroundColor: freezed == prompterBackgroundColor ? _self.prompterBackgroundColor : prompterBackgroundColor // ignore: cast_nullable_to_non_nullable
as Color,prompterTextColor: freezed == prompterTextColor ? _self.prompterTextColor : prompterTextColor // ignore: cast_nullable_to_non_nullable
as Color,keybindingsMapId: null == keybindingsMapId ? _self.keybindingsMapId : keybindingsMapId // ignore: cast_nullable_to_non_nullable
as int,config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as PrompterConfiguration,
  ));
}

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrompterConfigurationCopyWith<$Res> get config {
  
  return $PrompterConfigurationCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

// dart format on
