// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'example_freezed_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExampleFreezedState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExampleFreezedState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExampleFreezedState()';
}


}

/// @nodoc
class $ExampleFreezedStateCopyWith<$Res>  {
$ExampleFreezedStateCopyWith(ExampleFreezedState _, $Res Function(ExampleFreezedState) __);
}


/// Adds pattern-matching-related methods to [ExampleFreezedState].
extension ExampleFreezedStatePatterns on ExampleFreezedState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ExampleFreezedStateInitial value)?  initial,TResult Function( _ExampleFreezedStateLoading value)?  loading,TResult Function( _ExampleFreezedStateShowBanner value)?  showBanner,TResult Function( _ExampleFreezedStateData value)?  data,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExampleFreezedStateInitial() when initial != null:
return initial(_that);case _ExampleFreezedStateLoading() when loading != null:
return loading(_that);case _ExampleFreezedStateShowBanner() when showBanner != null:
return showBanner(_that);case _ExampleFreezedStateData() when data != null:
return data(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ExampleFreezedStateInitial value)  initial,required TResult Function( _ExampleFreezedStateLoading value)  loading,required TResult Function( _ExampleFreezedStateShowBanner value)  showBanner,required TResult Function( _ExampleFreezedStateData value)  data,}){
final _that = this;
switch (_that) {
case _ExampleFreezedStateInitial():
return initial(_that);case _ExampleFreezedStateLoading():
return loading(_that);case _ExampleFreezedStateShowBanner():
return showBanner(_that);case _ExampleFreezedStateData():
return data(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ExampleFreezedStateInitial value)?  initial,TResult? Function( _ExampleFreezedStateLoading value)?  loading,TResult? Function( _ExampleFreezedStateShowBanner value)?  showBanner,TResult? Function( _ExampleFreezedStateData value)?  data,}){
final _that = this;
switch (_that) {
case _ExampleFreezedStateInitial() when initial != null:
return initial(_that);case _ExampleFreezedStateLoading() when loading != null:
return loading(_that);case _ExampleFreezedStateShowBanner() when showBanner != null:
return showBanner(_that);case _ExampleFreezedStateData() when data != null:
return data(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<String> names,  String message)?  showBanner,TResult Function( List<String> names)?  data,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExampleFreezedStateInitial() when initial != null:
return initial();case _ExampleFreezedStateLoading() when loading != null:
return loading();case _ExampleFreezedStateShowBanner() when showBanner != null:
return showBanner(_that.names,_that.message);case _ExampleFreezedStateData() when data != null:
return data(_that.names);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<String> names,  String message)  showBanner,required TResult Function( List<String> names)  data,}) {final _that = this;
switch (_that) {
case _ExampleFreezedStateInitial():
return initial();case _ExampleFreezedStateLoading():
return loading();case _ExampleFreezedStateShowBanner():
return showBanner(_that.names,_that.message);case _ExampleFreezedStateData():
return data(_that.names);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<String> names,  String message)?  showBanner,TResult? Function( List<String> names)?  data,}) {final _that = this;
switch (_that) {
case _ExampleFreezedStateInitial() when initial != null:
return initial();case _ExampleFreezedStateLoading() when loading != null:
return loading();case _ExampleFreezedStateShowBanner() when showBanner != null:
return showBanner(_that.names,_that.message);case _ExampleFreezedStateData() when data != null:
return data(_that.names);case _:
  return null;

}
}

}

/// @nodoc


class _ExampleFreezedStateInitial implements ExampleFreezedState {
   _ExampleFreezedStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExampleFreezedStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExampleFreezedState.initial()';
}


}




/// @nodoc


class _ExampleFreezedStateLoading implements ExampleFreezedState {
   _ExampleFreezedStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExampleFreezedStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExampleFreezedState.loading()';
}


}




/// @nodoc


class _ExampleFreezedStateShowBanner implements ExampleFreezedState {
   _ExampleFreezedStateShowBanner({required final  List<String> names, required this.message}): _names = names;
  

 final  List<String> _names;
 List<String> get names {
  if (_names is EqualUnmodifiableListView) return _names;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_names);
}

 final  String message;

/// Create a copy of ExampleFreezedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExampleFreezedStateShowBannerCopyWith<_ExampleFreezedStateShowBanner> get copyWith => __$ExampleFreezedStateShowBannerCopyWithImpl<_ExampleFreezedStateShowBanner>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExampleFreezedStateShowBanner&&const DeepCollectionEquality().equals(other._names, _names)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_names),message);

@override
String toString() {
  return 'ExampleFreezedState.showBanner(names: $names, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ExampleFreezedStateShowBannerCopyWith<$Res> implements $ExampleFreezedStateCopyWith<$Res> {
  factory _$ExampleFreezedStateShowBannerCopyWith(_ExampleFreezedStateShowBanner value, $Res Function(_ExampleFreezedStateShowBanner) _then) = __$ExampleFreezedStateShowBannerCopyWithImpl;
@useResult
$Res call({
 List<String> names, String message
});




}
/// @nodoc
class __$ExampleFreezedStateShowBannerCopyWithImpl<$Res>
    implements _$ExampleFreezedStateShowBannerCopyWith<$Res> {
  __$ExampleFreezedStateShowBannerCopyWithImpl(this._self, this._then);

  final _ExampleFreezedStateShowBanner _self;
  final $Res Function(_ExampleFreezedStateShowBanner) _then;

/// Create a copy of ExampleFreezedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? names = null,Object? message = null,}) {
  return _then(_ExampleFreezedStateShowBanner(
names: null == names ? _self._names : names // ignore: cast_nullable_to_non_nullable
as List<String>,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ExampleFreezedStateData implements ExampleFreezedState {
   _ExampleFreezedStateData({required final  List<String> names}): _names = names;
  

 final  List<String> _names;
 List<String> get names {
  if (_names is EqualUnmodifiableListView) return _names;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_names);
}


/// Create a copy of ExampleFreezedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExampleFreezedStateDataCopyWith<_ExampleFreezedStateData> get copyWith => __$ExampleFreezedStateDataCopyWithImpl<_ExampleFreezedStateData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExampleFreezedStateData&&const DeepCollectionEquality().equals(other._names, _names));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_names));

@override
String toString() {
  return 'ExampleFreezedState.data(names: $names)';
}


}

/// @nodoc
abstract mixin class _$ExampleFreezedStateDataCopyWith<$Res> implements $ExampleFreezedStateCopyWith<$Res> {
  factory _$ExampleFreezedStateDataCopyWith(_ExampleFreezedStateData value, $Res Function(_ExampleFreezedStateData) _then) = __$ExampleFreezedStateDataCopyWithImpl;
@useResult
$Res call({
 List<String> names
});




}
/// @nodoc
class __$ExampleFreezedStateDataCopyWithImpl<$Res>
    implements _$ExampleFreezedStateDataCopyWith<$Res> {
  __$ExampleFreezedStateDataCopyWithImpl(this._self, this._then);

  final _ExampleFreezedStateData _self;
  final $Res Function(_ExampleFreezedStateData) _then;

/// Create a copy of ExampleFreezedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? names = null,}) {
  return _then(_ExampleFreezedStateData(
names: null == names ? _self._names : names // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$ExampleFreezedEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExampleFreezedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExampleFreezedEvent()';
}


}

/// @nodoc
class $ExampleFreezedEventCopyWith<$Res>  {
$ExampleFreezedEventCopyWith(ExampleFreezedEvent _, $Res Function(ExampleFreezedEvent) __);
}


/// Adds pattern-matching-related methods to [ExampleFreezedEvent].
extension ExampleFreezedEventPatterns on ExampleFreezedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ExampleFreezedEventFindNames value)?  findNames,TResult Function( _ExampleFreezedEventAddName value)?  addName,TResult Function( _ExampleFreezedEventRemoveName value)?  removeName,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExampleFreezedEventFindNames() when findNames != null:
return findNames(_that);case _ExampleFreezedEventAddName() when addName != null:
return addName(_that);case _ExampleFreezedEventRemoveName() when removeName != null:
return removeName(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ExampleFreezedEventFindNames value)  findNames,required TResult Function( _ExampleFreezedEventAddName value)  addName,required TResult Function( _ExampleFreezedEventRemoveName value)  removeName,}){
final _that = this;
switch (_that) {
case _ExampleFreezedEventFindNames():
return findNames(_that);case _ExampleFreezedEventAddName():
return addName(_that);case _ExampleFreezedEventRemoveName():
return removeName(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ExampleFreezedEventFindNames value)?  findNames,TResult? Function( _ExampleFreezedEventAddName value)?  addName,TResult? Function( _ExampleFreezedEventRemoveName value)?  removeName,}){
final _that = this;
switch (_that) {
case _ExampleFreezedEventFindNames() when findNames != null:
return findNames(_that);case _ExampleFreezedEventAddName() when addName != null:
return addName(_that);case _ExampleFreezedEventRemoveName() when removeName != null:
return removeName(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  findNames,TResult Function( String name)?  addName,TResult Function( String name)?  removeName,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExampleFreezedEventFindNames() when findNames != null:
return findNames();case _ExampleFreezedEventAddName() when addName != null:
return addName(_that.name);case _ExampleFreezedEventRemoveName() when removeName != null:
return removeName(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  findNames,required TResult Function( String name)  addName,required TResult Function( String name)  removeName,}) {final _that = this;
switch (_that) {
case _ExampleFreezedEventFindNames():
return findNames();case _ExampleFreezedEventAddName():
return addName(_that.name);case _ExampleFreezedEventRemoveName():
return removeName(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  findNames,TResult? Function( String name)?  addName,TResult? Function( String name)?  removeName,}) {final _that = this;
switch (_that) {
case _ExampleFreezedEventFindNames() when findNames != null:
return findNames();case _ExampleFreezedEventAddName() when addName != null:
return addName(_that.name);case _ExampleFreezedEventRemoveName() when removeName != null:
return removeName(_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _ExampleFreezedEventFindNames implements ExampleFreezedEvent {
  const _ExampleFreezedEventFindNames();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExampleFreezedEventFindNames);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExampleFreezedEvent.findNames()';
}


}




/// @nodoc


class _ExampleFreezedEventAddName implements ExampleFreezedEvent {
  const _ExampleFreezedEventAddName(this.name);
  

 final  String name;

/// Create a copy of ExampleFreezedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExampleFreezedEventAddNameCopyWith<_ExampleFreezedEventAddName> get copyWith => __$ExampleFreezedEventAddNameCopyWithImpl<_ExampleFreezedEventAddName>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExampleFreezedEventAddName&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'ExampleFreezedEvent.addName(name: $name)';
}


}

/// @nodoc
abstract mixin class _$ExampleFreezedEventAddNameCopyWith<$Res> implements $ExampleFreezedEventCopyWith<$Res> {
  factory _$ExampleFreezedEventAddNameCopyWith(_ExampleFreezedEventAddName value, $Res Function(_ExampleFreezedEventAddName) _then) = __$ExampleFreezedEventAddNameCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$ExampleFreezedEventAddNameCopyWithImpl<$Res>
    implements _$ExampleFreezedEventAddNameCopyWith<$Res> {
  __$ExampleFreezedEventAddNameCopyWithImpl(this._self, this._then);

  final _ExampleFreezedEventAddName _self;
  final $Res Function(_ExampleFreezedEventAddName) _then;

/// Create a copy of ExampleFreezedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_ExampleFreezedEventAddName(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ExampleFreezedEventRemoveName implements ExampleFreezedEvent {
  const _ExampleFreezedEventRemoveName(this.name);
  

 final  String name;

/// Create a copy of ExampleFreezedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExampleFreezedEventRemoveNameCopyWith<_ExampleFreezedEventRemoveName> get copyWith => __$ExampleFreezedEventRemoveNameCopyWithImpl<_ExampleFreezedEventRemoveName>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExampleFreezedEventRemoveName&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'ExampleFreezedEvent.removeName(name: $name)';
}


}

/// @nodoc
abstract mixin class _$ExampleFreezedEventRemoveNameCopyWith<$Res> implements $ExampleFreezedEventCopyWith<$Res> {
  factory _$ExampleFreezedEventRemoveNameCopyWith(_ExampleFreezedEventRemoveName value, $Res Function(_ExampleFreezedEventRemoveName) _then) = __$ExampleFreezedEventRemoveNameCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$ExampleFreezedEventRemoveNameCopyWithImpl<$Res>
    implements _$ExampleFreezedEventRemoveNameCopyWith<$Res> {
  __$ExampleFreezedEventRemoveNameCopyWithImpl(this._self, this._then);

  final _ExampleFreezedEventRemoveName _self;
  final $Res Function(_ExampleFreezedEventRemoveName) _then;

/// Create a copy of ExampleFreezedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_ExampleFreezedEventRemoveName(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
