// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sales_invoice_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SalesInvoiceMessage {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoiceMessage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SalesInvoiceMessage()';
}


}

/// @nodoc
class $SalesInvoiceMessageCopyWith<$Res>  {
$SalesInvoiceMessageCopyWith(SalesInvoiceMessage _, $Res Function(SalesInvoiceMessage) __);
}


/// Adds pattern-matching-related methods to [SalesInvoiceMessage].
extension SalesInvoiceMessagePatterns on SalesInvoiceMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SalesInvoiceInsufficientStock value)?  insufficientStock,TResult Function( SalesInvoiceNoItems value)?  noItems,TResult Function( SalesInvoicePersonRequired value)?  personRequired,TResult Function( SalesInvoicePaymentMethodRequired value)?  paymentMethodRequired,TResult Function( SalesInvoiceSaveError value)?  saveError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SalesInvoiceInsufficientStock() when insufficientStock != null:
return insufficientStock(_that);case SalesInvoiceNoItems() when noItems != null:
return noItems(_that);case SalesInvoicePersonRequired() when personRequired != null:
return personRequired(_that);case SalesInvoicePaymentMethodRequired() when paymentMethodRequired != null:
return paymentMethodRequired(_that);case SalesInvoiceSaveError() when saveError != null:
return saveError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SalesInvoiceInsufficientStock value)  insufficientStock,required TResult Function( SalesInvoiceNoItems value)  noItems,required TResult Function( SalesInvoicePersonRequired value)  personRequired,required TResult Function( SalesInvoicePaymentMethodRequired value)  paymentMethodRequired,required TResult Function( SalesInvoiceSaveError value)  saveError,}){
final _that = this;
switch (_that) {
case SalesInvoiceInsufficientStock():
return insufficientStock(_that);case SalesInvoiceNoItems():
return noItems(_that);case SalesInvoicePersonRequired():
return personRequired(_that);case SalesInvoicePaymentMethodRequired():
return paymentMethodRequired(_that);case SalesInvoiceSaveError():
return saveError(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SalesInvoiceInsufficientStock value)?  insufficientStock,TResult? Function( SalesInvoiceNoItems value)?  noItems,TResult? Function( SalesInvoicePersonRequired value)?  personRequired,TResult? Function( SalesInvoicePaymentMethodRequired value)?  paymentMethodRequired,TResult? Function( SalesInvoiceSaveError value)?  saveError,}){
final _that = this;
switch (_that) {
case SalesInvoiceInsufficientStock() when insufficientStock != null:
return insufficientStock(_that);case SalesInvoiceNoItems() when noItems != null:
return noItems(_that);case SalesInvoicePersonRequired() when personRequired != null:
return personRequired(_that);case SalesInvoicePaymentMethodRequired() when paymentMethodRequired != null:
return paymentMethodRequired(_that);case SalesInvoiceSaveError() when saveError != null:
return saveError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int available)?  insufficientStock,TResult Function()?  noItems,TResult Function()?  personRequired,TResult Function()?  paymentMethodRequired,TResult Function( RepositoryError error)?  saveError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SalesInvoiceInsufficientStock() when insufficientStock != null:
return insufficientStock(_that.available);case SalesInvoiceNoItems() when noItems != null:
return noItems();case SalesInvoicePersonRequired() when personRequired != null:
return personRequired();case SalesInvoicePaymentMethodRequired() when paymentMethodRequired != null:
return paymentMethodRequired();case SalesInvoiceSaveError() when saveError != null:
return saveError(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int available)  insufficientStock,required TResult Function()  noItems,required TResult Function()  personRequired,required TResult Function()  paymentMethodRequired,required TResult Function( RepositoryError error)  saveError,}) {final _that = this;
switch (_that) {
case SalesInvoiceInsufficientStock():
return insufficientStock(_that.available);case SalesInvoiceNoItems():
return noItems();case SalesInvoicePersonRequired():
return personRequired();case SalesInvoicePaymentMethodRequired():
return paymentMethodRequired();case SalesInvoiceSaveError():
return saveError(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int available)?  insufficientStock,TResult? Function()?  noItems,TResult? Function()?  personRequired,TResult? Function()?  paymentMethodRequired,TResult? Function( RepositoryError error)?  saveError,}) {final _that = this;
switch (_that) {
case SalesInvoiceInsufficientStock() when insufficientStock != null:
return insufficientStock(_that.available);case SalesInvoiceNoItems() when noItems != null:
return noItems();case SalesInvoicePersonRequired() when personRequired != null:
return personRequired();case SalesInvoicePaymentMethodRequired() when paymentMethodRequired != null:
return paymentMethodRequired();case SalesInvoiceSaveError() when saveError != null:
return saveError(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class SalesInvoiceInsufficientStock implements SalesInvoiceMessage {
  const SalesInvoiceInsufficientStock({required this.available});
  

 final  int available;

/// Create a copy of SalesInvoiceMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesInvoiceInsufficientStockCopyWith<SalesInvoiceInsufficientStock> get copyWith => _$SalesInvoiceInsufficientStockCopyWithImpl<SalesInvoiceInsufficientStock>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoiceInsufficientStock&&(identical(other.available, available) || other.available == available));
}


@override
int get hashCode {
    return Object.hash(runtimeType,available);
}

@override
String toString() {
    return 'SalesInvoiceMessage.insufficientStock(available: $available)';
}


}

/// @nodoc
abstract mixin class $SalesInvoiceInsufficientStockCopyWith<$Res> implements $SalesInvoiceMessageCopyWith<$Res> {
  factory $SalesInvoiceInsufficientStockCopyWith(SalesInvoiceInsufficientStock value, $Res Function(SalesInvoiceInsufficientStock) _then) = _$SalesInvoiceInsufficientStockCopyWithImpl;
@useResult
$Res call({
 int available
});




}
/// @nodoc
class _$SalesInvoiceInsufficientStockCopyWithImpl<$Res>
    implements $SalesInvoiceInsufficientStockCopyWith<$Res> {
  _$SalesInvoiceInsufficientStockCopyWithImpl(this._self, this._then);

  final SalesInvoiceInsufficientStock _self;
  final $Res Function(SalesInvoiceInsufficientStock) _then;

/// Create a copy of SalesInvoiceMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? available = null,}) {
  return _then(SalesInvoiceInsufficientStock(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SalesInvoiceNoItems implements SalesInvoiceMessage {
  const SalesInvoiceNoItems();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoiceNoItems);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SalesInvoiceMessage.noItems()';
}


}




/// @nodoc


class SalesInvoicePersonRequired implements SalesInvoiceMessage {
  const SalesInvoicePersonRequired();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoicePersonRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SalesInvoiceMessage.personRequired()';
}


}




/// @nodoc


class SalesInvoicePaymentMethodRequired implements SalesInvoiceMessage {
  const SalesInvoicePaymentMethodRequired();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoicePaymentMethodRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SalesInvoiceMessage.paymentMethodRequired()';
}


}




/// @nodoc


class SalesInvoiceSaveError implements SalesInvoiceMessage {
  const SalesInvoiceSaveError({required this.error});
  

 final  RepositoryError error;

/// Create a copy of SalesInvoiceMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesInvoiceSaveErrorCopyWith<SalesInvoiceSaveError> get copyWith => _$SalesInvoiceSaveErrorCopyWithImpl<SalesInvoiceSaveError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoiceSaveError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'SalesInvoiceMessage.saveError(error: $error)';
}


}

/// @nodoc
abstract mixin class $SalesInvoiceSaveErrorCopyWith<$Res> implements $SalesInvoiceMessageCopyWith<$Res> {
  factory $SalesInvoiceSaveErrorCopyWith(SalesInvoiceSaveError value, $Res Function(SalesInvoiceSaveError) _then) = _$SalesInvoiceSaveErrorCopyWithImpl;
@useResult
$Res call({
 RepositoryError error
});




}
/// @nodoc
class _$SalesInvoiceSaveErrorCopyWithImpl<$Res>
    implements $SalesInvoiceSaveErrorCopyWith<$Res> {
  _$SalesInvoiceSaveErrorCopyWithImpl(this._self, this._then);

  final SalesInvoiceSaveError _self;
  final $Res Function(SalesInvoiceSaveError) _then;

/// Create a copy of SalesInvoiceMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(SalesInvoiceSaveError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as RepositoryError,
  ));
}


}

/// @nodoc
mixin _$SalesInvoiceFormData {

 InvoiceType get invoiceType; PaymentMethodType? get paymentMethod; PersonSelection? get person; Map<int, InvoiceLineEntry> get linesByProductId; List<int> get orderedProductIds; bool get enableCodeGeneration; String get invoiceNumber; bool get isSubmitting;
/// Create a copy of SalesInvoiceFormData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesInvoiceFormDataCopyWith<SalesInvoiceFormData> get copyWith => _$SalesInvoiceFormDataCopyWithImpl<SalesInvoiceFormData>(this as SalesInvoiceFormData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SalesInvoiceFormData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoiceFormData&&(identical(other.invoiceType, _this.invoiceType) || other.invoiceType == _this.invoiceType)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.person, _this.person) || other.person == _this.person)&&const DeepCollectionEquality().equals(other.linesByProductId, _this.linesByProductId)&&const DeepCollectionEquality().equals(other.orderedProductIds, _this.orderedProductIds)&&(identical(other.enableCodeGeneration, _this.enableCodeGeneration) || other.enableCodeGeneration == _this.enableCodeGeneration)&&(identical(other.invoiceNumber, _this.invoiceNumber) || other.invoiceNumber == _this.invoiceNumber)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting));
}


@override
int get hashCode {
  final _this = this as SalesInvoiceFormData;
  return Object.hash(runtimeType,_this.invoiceType,_this.paymentMethod,_this.person,const DeepCollectionEquality().hash(_this.linesByProductId),const DeepCollectionEquality().hash(_this.orderedProductIds),_this.enableCodeGeneration,_this.invoiceNumber,_this.isSubmitting);
}

@override
String toString() {
  final _this = this as SalesInvoiceFormData;
  return 'SalesInvoiceFormData(invoiceType: ${_this.invoiceType}, paymentMethod: ${_this.paymentMethod}, person: ${_this.person}, linesByProductId: ${_this.linesByProductId}, orderedProductIds: ${_this.orderedProductIds}, enableCodeGeneration: ${_this.enableCodeGeneration}, invoiceNumber: ${_this.invoiceNumber}, isSubmitting: ${_this.isSubmitting})';
}


}

/// @nodoc
abstract mixin class $SalesInvoiceFormDataCopyWith<$Res>  {
  factory $SalesInvoiceFormDataCopyWith(SalesInvoiceFormData value, $Res Function(SalesInvoiceFormData) _then) = _$SalesInvoiceFormDataCopyWithImpl;
@useResult
$Res call({
 InvoiceType invoiceType, PaymentMethodType? paymentMethod, PersonSelection? person, Map<int, InvoiceLineEntry> linesByProductId, List<int> orderedProductIds, bool enableCodeGeneration, String invoiceNumber, bool isSubmitting
});




}
/// @nodoc
class _$SalesInvoiceFormDataCopyWithImpl<$Res>
    implements $SalesInvoiceFormDataCopyWith<$Res> {
  _$SalesInvoiceFormDataCopyWithImpl(this._self, this._then);

  final SalesInvoiceFormData _self;
  final $Res Function(SalesInvoiceFormData) _then;

/// Create a copy of SalesInvoiceFormData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? invoiceType = null,Object? paymentMethod = freezed,Object? person = freezed,Object? linesByProductId = null,Object? orderedProductIds = null,Object? enableCodeGeneration = null,Object? invoiceNumber = null,Object? isSubmitting = null,}) {
  return _then(SalesInvoiceFormData(
invoiceType: null == invoiceType ? _self.invoiceType : invoiceType // ignore: cast_nullable_to_non_nullable
as InvoiceType,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethodType?,person: freezed == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as PersonSelection?,linesByProductId: null == linesByProductId ? _self.linesByProductId : linesByProductId // ignore: cast_nullable_to_non_nullable
as Map<int, InvoiceLineEntry>,orderedProductIds: null == orderedProductIds ? _self.orderedProductIds : orderedProductIds // ignore: cast_nullable_to_non_nullable
as List<int>,enableCodeGeneration: null == enableCodeGeneration ? _self.enableCodeGeneration : enableCodeGeneration // ignore: cast_nullable_to_non_nullable
as bool,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SalesInvoiceFormData].
extension SalesInvoiceFormDataPatterns on SalesInvoiceFormData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SalesInvoiceFormData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SalesInvoiceFormData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SalesInvoiceFormData value)  $default,){
final _that = this;
switch (_that) {
case _SalesInvoiceFormData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SalesInvoiceFormData value)?  $default,){
final _that = this;
switch (_that) {
case _SalesInvoiceFormData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InvoiceType invoiceType,  PaymentMethodType? paymentMethod,  PersonSelection? person,  Map<int, InvoiceLineEntry> linesByProductId,  List<int> orderedProductIds,  bool enableCodeGeneration,  String invoiceNumber,  bool isSubmitting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SalesInvoiceFormData() when $default != null:
return $default(_that.invoiceType,_that.paymentMethod,_that.person,_that.linesByProductId,_that.orderedProductIds,_that.enableCodeGeneration,_that.invoiceNumber,_that.isSubmitting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InvoiceType invoiceType,  PaymentMethodType? paymentMethod,  PersonSelection? person,  Map<int, InvoiceLineEntry> linesByProductId,  List<int> orderedProductIds,  bool enableCodeGeneration,  String invoiceNumber,  bool isSubmitting)  $default,) {final _that = this;
switch (_that) {
case _SalesInvoiceFormData():
return $default(_that.invoiceType,_that.paymentMethod,_that.person,_that.linesByProductId,_that.orderedProductIds,_that.enableCodeGeneration,_that.invoiceNumber,_that.isSubmitting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InvoiceType invoiceType,  PaymentMethodType? paymentMethod,  PersonSelection? person,  Map<int, InvoiceLineEntry> linesByProductId,  List<int> orderedProductIds,  bool enableCodeGeneration,  String invoiceNumber,  bool isSubmitting)?  $default,) {final _that = this;
switch (_that) {
case _SalesInvoiceFormData() when $default != null:
return $default(_that.invoiceType,_that.paymentMethod,_that.person,_that.linesByProductId,_that.orderedProductIds,_that.enableCodeGeneration,_that.invoiceNumber,_that.isSubmitting);case _:
  return null;

}
}

}

/// @nodoc


class _SalesInvoiceFormData implements SalesInvoiceFormData {
  const _SalesInvoiceFormData({this.invoiceType = InvoiceType.exit, this.paymentMethod, this.person,  Map<int, InvoiceLineEntry> linesByProductId = const {},  List<int> orderedProductIds = const [], this.enableCodeGeneration = false, this.invoiceNumber = '', this.isSubmitting = false}): _linesByProductId = linesByProductId,_orderedProductIds = orderedProductIds;
  

@override@JsonKey() final  InvoiceType invoiceType;
@override final  PaymentMethodType? paymentMethod;
@override final  PersonSelection? person;
 final  Map<int, InvoiceLineEntry> _linesByProductId;
@override@JsonKey() Map<int, InvoiceLineEntry> get linesByProductId {
  if (_linesByProductId is EqualUnmodifiableMapView) return _linesByProductId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_linesByProductId);
}

 final  List<int> _orderedProductIds;
@override@JsonKey() List<int> get orderedProductIds {
  if (_orderedProductIds is EqualUnmodifiableListView) return _orderedProductIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orderedProductIds);
}

@override@JsonKey() final  bool enableCodeGeneration;
@override@JsonKey() final  String invoiceNumber;
@override@JsonKey() final  bool isSubmitting;

/// Create a copy of SalesInvoiceFormData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalesInvoiceFormDataCopyWith<_SalesInvoiceFormData> get copyWith => __$SalesInvoiceFormDataCopyWithImpl<_SalesInvoiceFormData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SalesInvoiceFormData&&(identical(other.invoiceType, invoiceType) || other.invoiceType == invoiceType)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.person, person) || other.person == person)&&const DeepCollectionEquality().equals(other.linesByProductId, _linesByProductId)&&const DeepCollectionEquality().equals(other.orderedProductIds, _orderedProductIds)&&(identical(other.enableCodeGeneration, enableCodeGeneration) || other.enableCodeGeneration == enableCodeGeneration)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,invoiceType,paymentMethod,person,const DeepCollectionEquality().hash(_linesByProductId),const DeepCollectionEquality().hash(_orderedProductIds),enableCodeGeneration,invoiceNumber,isSubmitting);
}

@override
String toString() {
    return 'SalesInvoiceFormData(invoiceType: $invoiceType, paymentMethod: $paymentMethod, person: $person, linesByProductId: $linesByProductId, orderedProductIds: $orderedProductIds, enableCodeGeneration: $enableCodeGeneration, invoiceNumber: $invoiceNumber, isSubmitting: $isSubmitting)';
}


}

/// @nodoc
abstract mixin class _$SalesInvoiceFormDataCopyWith<$Res> implements $SalesInvoiceFormDataCopyWith<$Res> {
  factory _$SalesInvoiceFormDataCopyWith(_SalesInvoiceFormData value, $Res Function(_SalesInvoiceFormData) _then) = __$SalesInvoiceFormDataCopyWithImpl;
@override @useResult
$Res call({
 InvoiceType invoiceType, PaymentMethodType? paymentMethod, PersonSelection? person, Map<int, InvoiceLineEntry> linesByProductId, List<int> orderedProductIds, bool enableCodeGeneration, String invoiceNumber, bool isSubmitting
});




}
/// @nodoc
class __$SalesInvoiceFormDataCopyWithImpl<$Res>
    implements _$SalesInvoiceFormDataCopyWith<$Res> {
  __$SalesInvoiceFormDataCopyWithImpl(this._self, this._then);

  final _SalesInvoiceFormData _self;
  final $Res Function(_SalesInvoiceFormData) _then;

/// Create a copy of SalesInvoiceFormData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invoiceType = null,Object? paymentMethod = freezed,Object? person = freezed,Object? linesByProductId = null,Object? orderedProductIds = null,Object? enableCodeGeneration = null,Object? invoiceNumber = null,Object? isSubmitting = null,}) {
  return _then(_SalesInvoiceFormData(
invoiceType: null == invoiceType ? _self.invoiceType : invoiceType // ignore: cast_nullable_to_non_nullable
as InvoiceType,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethodType?,person: freezed == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as PersonSelection?,linesByProductId: null == linesByProductId ? _self._linesByProductId : linesByProductId // ignore: cast_nullable_to_non_nullable
as Map<int, InvoiceLineEntry>,orderedProductIds: null == orderedProductIds ? _self._orderedProductIds : orderedProductIds // ignore: cast_nullable_to_non_nullable
as List<int>,enableCodeGeneration: null == enableCodeGeneration ? _self.enableCodeGeneration : enableCodeGeneration // ignore: cast_nullable_to_non_nullable
as bool,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$SalesInvoiceState {

 SalesInvoiceFormData get form;
/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesInvoiceStateCopyWith<SalesInvoiceState> get copyWith => _$SalesInvoiceStateCopyWithImpl<SalesInvoiceState>(this as SalesInvoiceState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SalesInvoiceState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoiceState&&(identical(other.form, _this.form) || other.form == _this.form));
}


@override
int get hashCode {
  final _this = this as SalesInvoiceState;
  return Object.hash(runtimeType,_this.form);
}

@override
String toString() {
  final _this = this as SalesInvoiceState;
  return 'SalesInvoiceState(form: ${_this.form})';
}


}

/// @nodoc
abstract mixin class $SalesInvoiceStateCopyWith<$Res>  {
  factory $SalesInvoiceStateCopyWith(SalesInvoiceState value, $Res Function(SalesInvoiceState) _then) = _$SalesInvoiceStateCopyWithImpl;
@useResult
$Res call({
 SalesInvoiceFormData form
});


$SalesInvoiceFormDataCopyWith<$Res> get form;

}
/// @nodoc
class _$SalesInvoiceStateCopyWithImpl<$Res>
    implements $SalesInvoiceStateCopyWith<$Res> {
  _$SalesInvoiceStateCopyWithImpl(this._self, this._then);

  final SalesInvoiceState _self;
  final $Res Function(SalesInvoiceState) _then;

/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? form = null,}) {
  return _then(_self.copyWith(
form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as SalesInvoiceFormData,
  ));
}
/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesInvoiceFormDataCopyWith<$Res> get form {
  
  return $SalesInvoiceFormDataCopyWith<$Res>(_self.form, (value) {
    return _then(_self.copyWith(form: value));
  });
}
}


/// Adds pattern-matching-related methods to [SalesInvoiceState].
extension SalesInvoiceStatePatterns on SalesInvoiceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SalesInvoiceEditing value)?  editing,TResult Function( SalesInvoiceFeedback value)?  feedback,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SalesInvoiceEditing() when editing != null:
return editing(_that);case SalesInvoiceFeedback() when feedback != null:
return feedback(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SalesInvoiceEditing value)  editing,required TResult Function( SalesInvoiceFeedback value)  feedback,}){
final _that = this;
switch (_that) {
case SalesInvoiceEditing():
return editing(_that);case SalesInvoiceFeedback():
return feedback(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SalesInvoiceEditing value)?  editing,TResult? Function( SalesInvoiceFeedback value)?  feedback,}){
final _that = this;
switch (_that) {
case SalesInvoiceEditing() when editing != null:
return editing(_that);case SalesInvoiceFeedback() when feedback != null:
return feedback(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SalesInvoiceFormData form)?  editing,TResult Function( SalesInvoiceFormData form,  SalesInvoiceMessage message)?  feedback,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SalesInvoiceEditing() when editing != null:
return editing(_that.form);case SalesInvoiceFeedback() when feedback != null:
return feedback(_that.form,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SalesInvoiceFormData form)  editing,required TResult Function( SalesInvoiceFormData form,  SalesInvoiceMessage message)  feedback,}) {final _that = this;
switch (_that) {
case SalesInvoiceEditing():
return editing(_that.form);case SalesInvoiceFeedback():
return feedback(_that.form,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SalesInvoiceFormData form)?  editing,TResult? Function( SalesInvoiceFormData form,  SalesInvoiceMessage message)?  feedback,}) {final _that = this;
switch (_that) {
case SalesInvoiceEditing() when editing != null:
return editing(_that.form);case SalesInvoiceFeedback() when feedback != null:
return feedback(_that.form,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class SalesInvoiceEditing implements SalesInvoiceState {
  const SalesInvoiceEditing({required this.form});
  

@override final  SalesInvoiceFormData form;

/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesInvoiceEditingCopyWith<SalesInvoiceEditing> get copyWith => _$SalesInvoiceEditingCopyWithImpl<SalesInvoiceEditing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoiceEditing&&(identical(other.form, form) || other.form == form));
}


@override
int get hashCode {
    return Object.hash(runtimeType,form);
}

@override
String toString() {
    return 'SalesInvoiceState.editing(form: $form)';
}


}

/// @nodoc
abstract mixin class $SalesInvoiceEditingCopyWith<$Res> implements $SalesInvoiceStateCopyWith<$Res> {
  factory $SalesInvoiceEditingCopyWith(SalesInvoiceEditing value, $Res Function(SalesInvoiceEditing) _then) = _$SalesInvoiceEditingCopyWithImpl;
@override @useResult
$Res call({
 SalesInvoiceFormData form
});


@override $SalesInvoiceFormDataCopyWith<$Res> get form;

}
/// @nodoc
class _$SalesInvoiceEditingCopyWithImpl<$Res>
    implements $SalesInvoiceEditingCopyWith<$Res> {
  _$SalesInvoiceEditingCopyWithImpl(this._self, this._then);

  final SalesInvoiceEditing _self;
  final $Res Function(SalesInvoiceEditing) _then;

/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? form = null,}) {
  return _then(SalesInvoiceEditing(
form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as SalesInvoiceFormData,
  ));
}

/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesInvoiceFormDataCopyWith<$Res> get form {
  
  return $SalesInvoiceFormDataCopyWith<$Res>(_self.form, (value) {
    return _then(_self.copyWith(form: value));
  });
}
}

/// @nodoc


class SalesInvoiceFeedback implements SalesInvoiceState {
  const SalesInvoiceFeedback({required this.form, required this.message});
  

@override final  SalesInvoiceFormData form;
 final  SalesInvoiceMessage message;

/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesInvoiceFeedbackCopyWith<SalesInvoiceFeedback> get copyWith => _$SalesInvoiceFeedbackCopyWithImpl<SalesInvoiceFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesInvoiceFeedback&&(identical(other.form, form) || other.form == form)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,form,message);
}

@override
String toString() {
    return 'SalesInvoiceState.feedback(form: $form, message: $message)';
}


}

/// @nodoc
abstract mixin class $SalesInvoiceFeedbackCopyWith<$Res> implements $SalesInvoiceStateCopyWith<$Res> {
  factory $SalesInvoiceFeedbackCopyWith(SalesInvoiceFeedback value, $Res Function(SalesInvoiceFeedback) _then) = _$SalesInvoiceFeedbackCopyWithImpl;
@override @useResult
$Res call({
 SalesInvoiceFormData form, SalesInvoiceMessage message
});


@override $SalesInvoiceFormDataCopyWith<$Res> get form;$SalesInvoiceMessageCopyWith<$Res> get message;

}
/// @nodoc
class _$SalesInvoiceFeedbackCopyWithImpl<$Res>
    implements $SalesInvoiceFeedbackCopyWith<$Res> {
  _$SalesInvoiceFeedbackCopyWithImpl(this._self, this._then);

  final SalesInvoiceFeedback _self;
  final $Res Function(SalesInvoiceFeedback) _then;

/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? form = null,Object? message = null,}) {
  return _then(SalesInvoiceFeedback(
form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as SalesInvoiceFormData,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as SalesInvoiceMessage,
  ));
}

/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesInvoiceFormDataCopyWith<$Res> get form {
  
  return $SalesInvoiceFormDataCopyWith<$Res>(_self.form, (value) {
    return _then(_self.copyWith(form: value));
  });
}/// Create a copy of SalesInvoiceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesInvoiceMessageCopyWith<$Res> get message {
  
  return $SalesInvoiceMessageCopyWith<$Res>(_self.message, (value) {
    return _then(_self.copyWith(message: value));
  });
}
}

// dart format on
