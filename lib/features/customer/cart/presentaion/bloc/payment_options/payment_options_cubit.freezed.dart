// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_options_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentOptionsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentOptionsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentOptionsState()';
}


}

/// @nodoc
class $PaymentOptionsStateCopyWith<$Res>  {
$PaymentOptionsStateCopyWith(PaymentOptionsState _, $Res Function(PaymentOptionsState) __);
}


/// Adds pattern-matching-related methods to [PaymentOptionsState].
extension PaymentOptionsStatePatterns on PaymentOptionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( PaymentSelectState value)?  paymentSelect,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case PaymentSelectState() when paymentSelect != null:
return paymentSelect(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( PaymentSelectState value)  paymentSelect,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case PaymentSelectState():
return paymentSelect(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( PaymentSelectState value)?  paymentSelect,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case PaymentSelectState() when paymentSelect != null:
return paymentSelect(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( PaymentMethod navBarenum)?  paymentSelect,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case PaymentSelectState() when paymentSelect != null:
return paymentSelect(_that.navBarenum);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( PaymentMethod navBarenum)  paymentSelect,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case PaymentSelectState():
return paymentSelect(_that.navBarenum);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( PaymentMethod navBarenum)?  paymentSelect,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case PaymentSelectState() when paymentSelect != null:
return paymentSelect(_that.navBarenum);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements PaymentOptionsState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentOptionsState.initial()';
}


}




/// @nodoc


class PaymentSelectState implements PaymentOptionsState {
  const PaymentSelectState({required this.navBarenum});
  

 final  PaymentMethod navBarenum;

/// Create a copy of PaymentOptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentSelectStateCopyWith<PaymentSelectState> get copyWith => _$PaymentSelectStateCopyWithImpl<PaymentSelectState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentSelectState&&(identical(other.navBarenum, navBarenum) || other.navBarenum == navBarenum));
}


@override
int get hashCode => Object.hash(runtimeType,navBarenum);

@override
String toString() {
  return 'PaymentOptionsState.paymentSelect(navBarenum: $navBarenum)';
}


}

/// @nodoc
abstract mixin class $PaymentSelectStateCopyWith<$Res> implements $PaymentOptionsStateCopyWith<$Res> {
  factory $PaymentSelectStateCopyWith(PaymentSelectState value, $Res Function(PaymentSelectState) _then) = _$PaymentSelectStateCopyWithImpl;
@useResult
$Res call({
 PaymentMethod navBarenum
});




}
/// @nodoc
class _$PaymentSelectStateCopyWithImpl<$Res>
    implements $PaymentSelectStateCopyWith<$Res> {
  _$PaymentSelectStateCopyWithImpl(this._self, this._then);

  final PaymentSelectState _self;
  final $Res Function(PaymentSelectState) _then;

/// Create a copy of PaymentOptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? navBarenum = null,}) {
  return _then(PaymentSelectState(
navBarenum: null == navBarenum ? _self.navBarenum : navBarenum // ignore: cast_nullable_to_non_nullable
as PaymentMethod,
  ));
}


}

// dart format on
