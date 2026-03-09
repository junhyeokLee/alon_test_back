// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sensor_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LocationData {

 double get lat; double get lng;
/// Create a copy of LocationData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationDataCopyWith<LocationData> get copyWith => _$LocationDataCopyWithImpl<LocationData>(this as LocationData, _$identity);

  /// Serializes this LocationData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationData&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lat,lng);

@override
String toString() {
  return 'LocationData(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class $LocationDataCopyWith<$Res>  {
  factory $LocationDataCopyWith(LocationData value, $Res Function(LocationData) _then) = _$LocationDataCopyWithImpl;
@useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class _$LocationDataCopyWithImpl<$Res>
    implements $LocationDataCopyWith<$Res> {
  _$LocationDataCopyWithImpl(this._self, this._then);

  final LocationData _self;
  final $Res Function(LocationData) _then;

/// Create a copy of LocationData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(_self.copyWith(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationData].
extension LocationDataPatterns on LocationData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationData value)  $default,){
final _that = this;
switch (_that) {
case _LocationData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationData value)?  $default,){
final _that = this;
switch (_that) {
case _LocationData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double lat,  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationData() when $default != null:
return $default(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double lat,  double lng)  $default,) {final _that = this;
switch (_that) {
case _LocationData():
return $default(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double lat,  double lng)?  $default,) {final _that = this;
switch (_that) {
case _LocationData() when $default != null:
return $default(_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationData implements LocationData {
  const _LocationData({required this.lat, required this.lng});
  factory _LocationData.fromJson(Map<String, dynamic> json) => _$LocationDataFromJson(json);

@override final  double lat;
@override final  double lng;

/// Create a copy of LocationData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationDataCopyWith<_LocationData> get copyWith => __$LocationDataCopyWithImpl<_LocationData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationData&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lat,lng);

@override
String toString() {
  return 'LocationData(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$LocationDataCopyWith<$Res> implements $LocationDataCopyWith<$Res> {
  factory _$LocationDataCopyWith(_LocationData value, $Res Function(_LocationData) _then) = __$LocationDataCopyWithImpl;
@override @useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class __$LocationDataCopyWithImpl<$Res>
    implements _$LocationDataCopyWith<$Res> {
  __$LocationDataCopyWithImpl(this._self, this._then);

  final _LocationData _self;
  final $Res Function(_LocationData) _then;

/// Create a copy of LocationData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(_LocationData(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SensorMetrics {

 double get temperature; double get humidity; double get pressure;@JsonKey(name: 'air_quality') int get airQuality;
/// Create a copy of SensorMetrics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SensorMetricsCopyWith<SensorMetrics> get copyWith => _$SensorMetricsCopyWithImpl<SensorMetrics>(this as SensorMetrics, _$identity);

  /// Serializes this SensorMetrics to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SensorMetrics&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.pressure, pressure) || other.pressure == pressure)&&(identical(other.airQuality, airQuality) || other.airQuality == airQuality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperature,humidity,pressure,airQuality);

@override
String toString() {
  return 'SensorMetrics(temperature: $temperature, humidity: $humidity, pressure: $pressure, airQuality: $airQuality)';
}


}

/// @nodoc
abstract mixin class $SensorMetricsCopyWith<$Res>  {
  factory $SensorMetricsCopyWith(SensorMetrics value, $Res Function(SensorMetrics) _then) = _$SensorMetricsCopyWithImpl;
@useResult
$Res call({
 double temperature, double humidity, double pressure,@JsonKey(name: 'air_quality') int airQuality
});




}
/// @nodoc
class _$SensorMetricsCopyWithImpl<$Res>
    implements $SensorMetricsCopyWith<$Res> {
  _$SensorMetricsCopyWithImpl(this._self, this._then);

  final SensorMetrics _self;
  final $Res Function(SensorMetrics) _then;

/// Create a copy of SensorMetrics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperature = null,Object? humidity = null,Object? pressure = null,Object? airQuality = null,}) {
  return _then(_self.copyWith(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double,pressure: null == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as double,airQuality: null == airQuality ? _self.airQuality : airQuality // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SensorMetrics].
extension SensorMetricsPatterns on SensorMetrics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SensorMetrics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SensorMetrics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SensorMetrics value)  $default,){
final _that = this;
switch (_that) {
case _SensorMetrics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SensorMetrics value)?  $default,){
final _that = this;
switch (_that) {
case _SensorMetrics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double temperature,  double humidity,  double pressure, @JsonKey(name: 'air_quality')  int airQuality)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SensorMetrics() when $default != null:
return $default(_that.temperature,_that.humidity,_that.pressure,_that.airQuality);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double temperature,  double humidity,  double pressure, @JsonKey(name: 'air_quality')  int airQuality)  $default,) {final _that = this;
switch (_that) {
case _SensorMetrics():
return $default(_that.temperature,_that.humidity,_that.pressure,_that.airQuality);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double temperature,  double humidity,  double pressure, @JsonKey(name: 'air_quality')  int airQuality)?  $default,) {final _that = this;
switch (_that) {
case _SensorMetrics() when $default != null:
return $default(_that.temperature,_that.humidity,_that.pressure,_that.airQuality);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SensorMetrics implements SensorMetrics {
  const _SensorMetrics({required this.temperature, required this.humidity, required this.pressure, @JsonKey(name: 'air_quality') required this.airQuality});
  factory _SensorMetrics.fromJson(Map<String, dynamic> json) => _$SensorMetricsFromJson(json);

@override final  double temperature;
@override final  double humidity;
@override final  double pressure;
@override@JsonKey(name: 'air_quality') final  int airQuality;

/// Create a copy of SensorMetrics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SensorMetricsCopyWith<_SensorMetrics> get copyWith => __$SensorMetricsCopyWithImpl<_SensorMetrics>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SensorMetricsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SensorMetrics&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.pressure, pressure) || other.pressure == pressure)&&(identical(other.airQuality, airQuality) || other.airQuality == airQuality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperature,humidity,pressure,airQuality);

@override
String toString() {
  return 'SensorMetrics(temperature: $temperature, humidity: $humidity, pressure: $pressure, airQuality: $airQuality)';
}


}

/// @nodoc
abstract mixin class _$SensorMetricsCopyWith<$Res> implements $SensorMetricsCopyWith<$Res> {
  factory _$SensorMetricsCopyWith(_SensorMetrics value, $Res Function(_SensorMetrics) _then) = __$SensorMetricsCopyWithImpl;
@override @useResult
$Res call({
 double temperature, double humidity, double pressure,@JsonKey(name: 'air_quality') int airQuality
});




}
/// @nodoc
class __$SensorMetricsCopyWithImpl<$Res>
    implements _$SensorMetricsCopyWith<$Res> {
  __$SensorMetricsCopyWithImpl(this._self, this._then);

  final _SensorMetrics _self;
  final $Res Function(_SensorMetrics) _then;

/// Create a copy of SensorMetrics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperature = null,Object? humidity = null,Object? pressure = null,Object? airQuality = null,}) {
  return _then(_SensorMetrics(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double,pressure: null == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as double,airQuality: null == airQuality ? _self.airQuality : airQuality // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SensorData {

 int get id;@JsonKey(name: 'serial_number') String get serialNumber; DateTime get timestamp;@JsonKey(name: 'server_received_at') DateTime get serverReceivedAt; String get mode; SensorMetrics get metrics; LocationData get location; String get status;
/// Create a copy of SensorData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SensorDataCopyWith<SensorData> get copyWith => _$SensorDataCopyWithImpl<SensorData>(this as SensorData, _$identity);

  /// Serializes this SensorData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SensorData&&(identical(other.id, id) || other.id == id)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.serverReceivedAt, serverReceivedAt) || other.serverReceivedAt == serverReceivedAt)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.metrics, metrics) || other.metrics == metrics)&&(identical(other.location, location) || other.location == location)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,serialNumber,timestamp,serverReceivedAt,mode,metrics,location,status);

@override
String toString() {
  return 'SensorData(id: $id, serialNumber: $serialNumber, timestamp: $timestamp, serverReceivedAt: $serverReceivedAt, mode: $mode, metrics: $metrics, location: $location, status: $status)';
}


}

/// @nodoc
abstract mixin class $SensorDataCopyWith<$Res>  {
  factory $SensorDataCopyWith(SensorData value, $Res Function(SensorData) _then) = _$SensorDataCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'serial_number') String serialNumber, DateTime timestamp,@JsonKey(name: 'server_received_at') DateTime serverReceivedAt, String mode, SensorMetrics metrics, LocationData location, String status
});


$SensorMetricsCopyWith<$Res> get metrics;$LocationDataCopyWith<$Res> get location;

}
/// @nodoc
class _$SensorDataCopyWithImpl<$Res>
    implements $SensorDataCopyWith<$Res> {
  _$SensorDataCopyWithImpl(this._self, this._then);

  final SensorData _self;
  final $Res Function(SensorData) _then;

/// Create a copy of SensorData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? serialNumber = null,Object? timestamp = null,Object? serverReceivedAt = null,Object? mode = null,Object? metrics = null,Object? location = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,serverReceivedAt: null == serverReceivedAt ? _self.serverReceivedAt : serverReceivedAt // ignore: cast_nullable_to_non_nullable
as DateTime,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as SensorMetrics,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as LocationData,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of SensorData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SensorMetricsCopyWith<$Res> get metrics {
  
  return $SensorMetricsCopyWith<$Res>(_self.metrics, (value) {
    return _then(_self.copyWith(metrics: value));
  });
}/// Create a copy of SensorData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationDataCopyWith<$Res> get location {
  
  return $LocationDataCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [SensorData].
extension SensorDataPatterns on SensorData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SensorData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SensorData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SensorData value)  $default,){
final _that = this;
switch (_that) {
case _SensorData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SensorData value)?  $default,){
final _that = this;
switch (_that) {
case _SensorData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'serial_number')  String serialNumber,  DateTime timestamp, @JsonKey(name: 'server_received_at')  DateTime serverReceivedAt,  String mode,  SensorMetrics metrics,  LocationData location,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SensorData() when $default != null:
return $default(_that.id,_that.serialNumber,_that.timestamp,_that.serverReceivedAt,_that.mode,_that.metrics,_that.location,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'serial_number')  String serialNumber,  DateTime timestamp, @JsonKey(name: 'server_received_at')  DateTime serverReceivedAt,  String mode,  SensorMetrics metrics,  LocationData location,  String status)  $default,) {final _that = this;
switch (_that) {
case _SensorData():
return $default(_that.id,_that.serialNumber,_that.timestamp,_that.serverReceivedAt,_that.mode,_that.metrics,_that.location,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'serial_number')  String serialNumber,  DateTime timestamp, @JsonKey(name: 'server_received_at')  DateTime serverReceivedAt,  String mode,  SensorMetrics metrics,  LocationData location,  String status)?  $default,) {final _that = this;
switch (_that) {
case _SensorData() when $default != null:
return $default(_that.id,_that.serialNumber,_that.timestamp,_that.serverReceivedAt,_that.mode,_that.metrics,_that.location,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SensorData implements SensorData {
  const _SensorData({required this.id, @JsonKey(name: 'serial_number') required this.serialNumber, required this.timestamp, @JsonKey(name: 'server_received_at') required this.serverReceivedAt, required this.mode, required this.metrics, required this.location, required this.status});
  factory _SensorData.fromJson(Map<String, dynamic> json) => _$SensorDataFromJson(json);

@override final  int id;
@override@JsonKey(name: 'serial_number') final  String serialNumber;
@override final  DateTime timestamp;
@override@JsonKey(name: 'server_received_at') final  DateTime serverReceivedAt;
@override final  String mode;
@override final  SensorMetrics metrics;
@override final  LocationData location;
@override final  String status;

/// Create a copy of SensorData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SensorDataCopyWith<_SensorData> get copyWith => __$SensorDataCopyWithImpl<_SensorData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SensorDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SensorData&&(identical(other.id, id) || other.id == id)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.serverReceivedAt, serverReceivedAt) || other.serverReceivedAt == serverReceivedAt)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.metrics, metrics) || other.metrics == metrics)&&(identical(other.location, location) || other.location == location)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,serialNumber,timestamp,serverReceivedAt,mode,metrics,location,status);

@override
String toString() {
  return 'SensorData(id: $id, serialNumber: $serialNumber, timestamp: $timestamp, serverReceivedAt: $serverReceivedAt, mode: $mode, metrics: $metrics, location: $location, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SensorDataCopyWith<$Res> implements $SensorDataCopyWith<$Res> {
  factory _$SensorDataCopyWith(_SensorData value, $Res Function(_SensorData) _then) = __$SensorDataCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'serial_number') String serialNumber, DateTime timestamp,@JsonKey(name: 'server_received_at') DateTime serverReceivedAt, String mode, SensorMetrics metrics, LocationData location, String status
});


@override $SensorMetricsCopyWith<$Res> get metrics;@override $LocationDataCopyWith<$Res> get location;

}
/// @nodoc
class __$SensorDataCopyWithImpl<$Res>
    implements _$SensorDataCopyWith<$Res> {
  __$SensorDataCopyWithImpl(this._self, this._then);

  final _SensorData _self;
  final $Res Function(_SensorData) _then;

/// Create a copy of SensorData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? serialNumber = null,Object? timestamp = null,Object? serverReceivedAt = null,Object? mode = null,Object? metrics = null,Object? location = null,Object? status = null,}) {
  return _then(_SensorData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,serverReceivedAt: null == serverReceivedAt ? _self.serverReceivedAt : serverReceivedAt // ignore: cast_nullable_to_non_nullable
as DateTime,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as SensorMetrics,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as LocationData,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of SensorData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SensorMetricsCopyWith<$Res> get metrics {
  
  return $SensorMetricsCopyWith<$Res>(_self.metrics, (value) {
    return _then(_self.copyWith(metrics: value));
  });
}/// Create a copy of SensorData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationDataCopyWith<$Res> get location {
  
  return $LocationDataCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$PaginationData {

@JsonKey(name: 'total_count') int get totalCount;@JsonKey(name: 'current_page') int get currentPage; int get limit;@JsonKey(name: 'total_pages') int get totalPages;@JsonKey(name: 'has_next_page') bool get hasNextPage;@JsonKey(name: 'has_prev_page') bool get hasPrevPage;
/// Create a copy of PaginationData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginationDataCopyWith<PaginationData> get copyWith => _$PaginationDataCopyWithImpl<PaginationData>(this as PaginationData, _$identity);

  /// Serializes this PaginationData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginationData&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage)&&(identical(other.hasPrevPage, hasPrevPage) || other.hasPrevPage == hasPrevPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalCount,currentPage,limit,totalPages,hasNextPage,hasPrevPage);

@override
String toString() {
  return 'PaginationData(totalCount: $totalCount, currentPage: $currentPage, limit: $limit, totalPages: $totalPages, hasNextPage: $hasNextPage, hasPrevPage: $hasPrevPage)';
}


}

/// @nodoc
abstract mixin class $PaginationDataCopyWith<$Res>  {
  factory $PaginationDataCopyWith(PaginationData value, $Res Function(PaginationData) _then) = _$PaginationDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_count') int totalCount,@JsonKey(name: 'current_page') int currentPage, int limit,@JsonKey(name: 'total_pages') int totalPages,@JsonKey(name: 'has_next_page') bool hasNextPage,@JsonKey(name: 'has_prev_page') bool hasPrevPage
});




}
/// @nodoc
class _$PaginationDataCopyWithImpl<$Res>
    implements $PaginationDataCopyWith<$Res> {
  _$PaginationDataCopyWithImpl(this._self, this._then);

  final PaginationData _self;
  final $Res Function(PaginationData) _then;

/// Create a copy of PaginationData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalCount = null,Object? currentPage = null,Object? limit = null,Object? totalPages = null,Object? hasNextPage = null,Object? hasPrevPage = null,}) {
  return _then(_self.copyWith(
totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,hasPrevPage: null == hasPrevPage ? _self.hasPrevPage : hasPrevPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginationData].
extension PaginationDataPatterns on PaginationData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginationData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginationData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginationData value)  $default,){
final _that = this;
switch (_that) {
case _PaginationData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginationData value)?  $default,){
final _that = this;
switch (_that) {
case _PaginationData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_count')  int totalCount, @JsonKey(name: 'current_page')  int currentPage,  int limit, @JsonKey(name: 'total_pages')  int totalPages, @JsonKey(name: 'has_next_page')  bool hasNextPage, @JsonKey(name: 'has_prev_page')  bool hasPrevPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginationData() when $default != null:
return $default(_that.totalCount,_that.currentPage,_that.limit,_that.totalPages,_that.hasNextPage,_that.hasPrevPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_count')  int totalCount, @JsonKey(name: 'current_page')  int currentPage,  int limit, @JsonKey(name: 'total_pages')  int totalPages, @JsonKey(name: 'has_next_page')  bool hasNextPage, @JsonKey(name: 'has_prev_page')  bool hasPrevPage)  $default,) {final _that = this;
switch (_that) {
case _PaginationData():
return $default(_that.totalCount,_that.currentPage,_that.limit,_that.totalPages,_that.hasNextPage,_that.hasPrevPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_count')  int totalCount, @JsonKey(name: 'current_page')  int currentPage,  int limit, @JsonKey(name: 'total_pages')  int totalPages, @JsonKey(name: 'has_next_page')  bool hasNextPage, @JsonKey(name: 'has_prev_page')  bool hasPrevPage)?  $default,) {final _that = this;
switch (_that) {
case _PaginationData() when $default != null:
return $default(_that.totalCount,_that.currentPage,_that.limit,_that.totalPages,_that.hasNextPage,_that.hasPrevPage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginationData implements PaginationData {
  const _PaginationData({@JsonKey(name: 'total_count') required this.totalCount, @JsonKey(name: 'current_page') required this.currentPage, required this.limit, @JsonKey(name: 'total_pages') required this.totalPages, @JsonKey(name: 'has_next_page') required this.hasNextPage, @JsonKey(name: 'has_prev_page') required this.hasPrevPage});
  factory _PaginationData.fromJson(Map<String, dynamic> json) => _$PaginationDataFromJson(json);

@override@JsonKey(name: 'total_count') final  int totalCount;
@override@JsonKey(name: 'current_page') final  int currentPage;
@override final  int limit;
@override@JsonKey(name: 'total_pages') final  int totalPages;
@override@JsonKey(name: 'has_next_page') final  bool hasNextPage;
@override@JsonKey(name: 'has_prev_page') final  bool hasPrevPage;

/// Create a copy of PaginationData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginationDataCopyWith<_PaginationData> get copyWith => __$PaginationDataCopyWithImpl<_PaginationData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginationDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginationData&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage)&&(identical(other.hasPrevPage, hasPrevPage) || other.hasPrevPage == hasPrevPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalCount,currentPage,limit,totalPages,hasNextPage,hasPrevPage);

@override
String toString() {
  return 'PaginationData(totalCount: $totalCount, currentPage: $currentPage, limit: $limit, totalPages: $totalPages, hasNextPage: $hasNextPage, hasPrevPage: $hasPrevPage)';
}


}

/// @nodoc
abstract mixin class _$PaginationDataCopyWith<$Res> implements $PaginationDataCopyWith<$Res> {
  factory _$PaginationDataCopyWith(_PaginationData value, $Res Function(_PaginationData) _then) = __$PaginationDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_count') int totalCount,@JsonKey(name: 'current_page') int currentPage, int limit,@JsonKey(name: 'total_pages') int totalPages,@JsonKey(name: 'has_next_page') bool hasNextPage,@JsonKey(name: 'has_prev_page') bool hasPrevPage
});




}
/// @nodoc
class __$PaginationDataCopyWithImpl<$Res>
    implements _$PaginationDataCopyWith<$Res> {
  __$PaginationDataCopyWithImpl(this._self, this._then);

  final _PaginationData _self;
  final $Res Function(_PaginationData) _then;

/// Create a copy of PaginationData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalCount = null,Object? currentPage = null,Object? limit = null,Object? totalPages = null,Object? hasNextPage = null,Object? hasPrevPage = null,}) {
  return _then(_PaginationData(
totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,hasPrevPage: null == hasPrevPage ? _self.hasPrevPage : hasPrevPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PaginatedSensorResponse {

 bool get success; List<SensorData> get data; PaginationData get pagination;
/// Create a copy of PaginatedSensorResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedSensorResponseCopyWith<PaginatedSensorResponse> get copyWith => _$PaginatedSensorResponseCopyWithImpl<PaginatedSensorResponse>(this as PaginatedSensorResponse, _$identity);

  /// Serializes this PaginatedSensorResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedSensorResponse&&(identical(other.success, success) || other.success == success)&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,const DeepCollectionEquality().hash(data),pagination);

@override
String toString() {
  return 'PaginatedSensorResponse(success: $success, data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class $PaginatedSensorResponseCopyWith<$Res>  {
  factory $PaginatedSensorResponseCopyWith(PaginatedSensorResponse value, $Res Function(PaginatedSensorResponse) _then) = _$PaginatedSensorResponseCopyWithImpl;
@useResult
$Res call({
 bool success, List<SensorData> data, PaginationData pagination
});


$PaginationDataCopyWith<$Res> get pagination;

}
/// @nodoc
class _$PaginatedSensorResponseCopyWithImpl<$Res>
    implements $PaginatedSensorResponseCopyWith<$Res> {
  _$PaginatedSensorResponseCopyWithImpl(this._self, this._then);

  final PaginatedSensorResponse _self;
  final $Res Function(PaginatedSensorResponse) _then;

/// Create a copy of PaginatedSensorResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = null,Object? pagination = null,}) {
  return _then(_self.copyWith(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<SensorData>,pagination: null == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as PaginationData,
  ));
}
/// Create a copy of PaginatedSensorResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationDataCopyWith<$Res> get pagination {
  
  return $PaginationDataCopyWith<$Res>(_self.pagination, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// Adds pattern-matching-related methods to [PaginatedSensorResponse].
extension PaginatedSensorResponsePatterns on PaginatedSensorResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedSensorResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedSensorResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedSensorResponse value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedSensorResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedSensorResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedSensorResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  List<SensorData> data,  PaginationData pagination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedSensorResponse() when $default != null:
return $default(_that.success,_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  List<SensorData> data,  PaginationData pagination)  $default,) {final _that = this;
switch (_that) {
case _PaginatedSensorResponse():
return $default(_that.success,_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  List<SensorData> data,  PaginationData pagination)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedSensorResponse() when $default != null:
return $default(_that.success,_that.data,_that.pagination);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedSensorResponse implements PaginatedSensorResponse {
  const _PaginatedSensorResponse({required this.success, required final  List<SensorData> data, required this.pagination}): _data = data;
  factory _PaginatedSensorResponse.fromJson(Map<String, dynamic> json) => _$PaginatedSensorResponseFromJson(json);

@override final  bool success;
 final  List<SensorData> _data;
@override List<SensorData> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  PaginationData pagination;

/// Create a copy of PaginatedSensorResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedSensorResponseCopyWith<_PaginatedSensorResponse> get copyWith => __$PaginatedSensorResponseCopyWithImpl<_PaginatedSensorResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedSensorResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedSensorResponse&&(identical(other.success, success) || other.success == success)&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,const DeepCollectionEquality().hash(_data),pagination);

@override
String toString() {
  return 'PaginatedSensorResponse(success: $success, data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class _$PaginatedSensorResponseCopyWith<$Res> implements $PaginatedSensorResponseCopyWith<$Res> {
  factory _$PaginatedSensorResponseCopyWith(_PaginatedSensorResponse value, $Res Function(_PaginatedSensorResponse) _then) = __$PaginatedSensorResponseCopyWithImpl;
@override @useResult
$Res call({
 bool success, List<SensorData> data, PaginationData pagination
});


@override $PaginationDataCopyWith<$Res> get pagination;

}
/// @nodoc
class __$PaginatedSensorResponseCopyWithImpl<$Res>
    implements _$PaginatedSensorResponseCopyWith<$Res> {
  __$PaginatedSensorResponseCopyWithImpl(this._self, this._then);

  final _PaginatedSensorResponse _self;
  final $Res Function(_PaginatedSensorResponse) _then;

/// Create a copy of PaginatedSensorResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = null,Object? pagination = null,}) {
  return _then(_PaginatedSensorResponse(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<SensorData>,pagination: null == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as PaginationData,
  ));
}

/// Create a copy of PaginatedSensorResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationDataCopyWith<$Res> get pagination {
  
  return $PaginationDataCopyWith<$Res>(_self.pagination, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// @nodoc
mixin _$SensorStatus {

@JsonKey(name: 'serial_number') String get serialNumber;@JsonKey(name: 'last_received_at') DateTime get lastReceivedAt; String get mode; String get status;
/// Create a copy of SensorStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SensorStatusCopyWith<SensorStatus> get copyWith => _$SensorStatusCopyWithImpl<SensorStatus>(this as SensorStatus, _$identity);

  /// Serializes this SensorStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SensorStatus&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.lastReceivedAt, lastReceivedAt) || other.lastReceivedAt == lastReceivedAt)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serialNumber,lastReceivedAt,mode,status);

@override
String toString() {
  return 'SensorStatus(serialNumber: $serialNumber, lastReceivedAt: $lastReceivedAt, mode: $mode, status: $status)';
}


}

/// @nodoc
abstract mixin class $SensorStatusCopyWith<$Res>  {
  factory $SensorStatusCopyWith(SensorStatus value, $Res Function(SensorStatus) _then) = _$SensorStatusCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'serial_number') String serialNumber,@JsonKey(name: 'last_received_at') DateTime lastReceivedAt, String mode, String status
});




}
/// @nodoc
class _$SensorStatusCopyWithImpl<$Res>
    implements $SensorStatusCopyWith<$Res> {
  _$SensorStatusCopyWithImpl(this._self, this._then);

  final SensorStatus _self;
  final $Res Function(SensorStatus) _then;

/// Create a copy of SensorStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serialNumber = null,Object? lastReceivedAt = null,Object? mode = null,Object? status = null,}) {
  return _then(_self.copyWith(
serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,lastReceivedAt: null == lastReceivedAt ? _self.lastReceivedAt : lastReceivedAt // ignore: cast_nullable_to_non_nullable
as DateTime,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SensorStatus].
extension SensorStatusPatterns on SensorStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SensorStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SensorStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SensorStatus value)  $default,){
final _that = this;
switch (_that) {
case _SensorStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SensorStatus value)?  $default,){
final _that = this;
switch (_that) {
case _SensorStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'serial_number')  String serialNumber, @JsonKey(name: 'last_received_at')  DateTime lastReceivedAt,  String mode,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SensorStatus() when $default != null:
return $default(_that.serialNumber,_that.lastReceivedAt,_that.mode,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'serial_number')  String serialNumber, @JsonKey(name: 'last_received_at')  DateTime lastReceivedAt,  String mode,  String status)  $default,) {final _that = this;
switch (_that) {
case _SensorStatus():
return $default(_that.serialNumber,_that.lastReceivedAt,_that.mode,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'serial_number')  String serialNumber, @JsonKey(name: 'last_received_at')  DateTime lastReceivedAt,  String mode,  String status)?  $default,) {final _that = this;
switch (_that) {
case _SensorStatus() when $default != null:
return $default(_that.serialNumber,_that.lastReceivedAt,_that.mode,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SensorStatus implements SensorStatus {
  const _SensorStatus({@JsonKey(name: 'serial_number') required this.serialNumber, @JsonKey(name: 'last_received_at') required this.lastReceivedAt, required this.mode, required this.status});
  factory _SensorStatus.fromJson(Map<String, dynamic> json) => _$SensorStatusFromJson(json);

@override@JsonKey(name: 'serial_number') final  String serialNumber;
@override@JsonKey(name: 'last_received_at') final  DateTime lastReceivedAt;
@override final  String mode;
@override final  String status;

/// Create a copy of SensorStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SensorStatusCopyWith<_SensorStatus> get copyWith => __$SensorStatusCopyWithImpl<_SensorStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SensorStatusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SensorStatus&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.lastReceivedAt, lastReceivedAt) || other.lastReceivedAt == lastReceivedAt)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serialNumber,lastReceivedAt,mode,status);

@override
String toString() {
  return 'SensorStatus(serialNumber: $serialNumber, lastReceivedAt: $lastReceivedAt, mode: $mode, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SensorStatusCopyWith<$Res> implements $SensorStatusCopyWith<$Res> {
  factory _$SensorStatusCopyWith(_SensorStatus value, $Res Function(_SensorStatus) _then) = __$SensorStatusCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'serial_number') String serialNumber,@JsonKey(name: 'last_received_at') DateTime lastReceivedAt, String mode, String status
});




}
/// @nodoc
class __$SensorStatusCopyWithImpl<$Res>
    implements _$SensorStatusCopyWith<$Res> {
  __$SensorStatusCopyWithImpl(this._self, this._then);

  final _SensorStatus _self;
  final $Res Function(_SensorStatus) _then;

/// Create a copy of SensorStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serialNumber = null,Object? lastReceivedAt = null,Object? mode = null,Object? status = null,}) {
  return _then(_SensorStatus(
serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,lastReceivedAt: null == lastReceivedAt ? _self.lastReceivedAt : lastReceivedAt // ignore: cast_nullable_to_non_nullable
as DateTime,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StatsData {

@JsonKey(name: 'total_records') int get totalRecords;@JsonKey(name: 'average_temperature') double get averageTemperature;@JsonKey(name: 'average_humidity') double get averageHumidity;@JsonKey(name: 'status_summary') Map<String, int> get statusSummary;
/// Create a copy of StatsData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsDataCopyWith<StatsData> get copyWith => _$StatsDataCopyWithImpl<StatsData>(this as StatsData, _$identity);

  /// Serializes this StatsData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsData&&(identical(other.totalRecords, totalRecords) || other.totalRecords == totalRecords)&&(identical(other.averageTemperature, averageTemperature) || other.averageTemperature == averageTemperature)&&(identical(other.averageHumidity, averageHumidity) || other.averageHumidity == averageHumidity)&&const DeepCollectionEquality().equals(other.statusSummary, statusSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRecords,averageTemperature,averageHumidity,const DeepCollectionEquality().hash(statusSummary));

@override
String toString() {
  return 'StatsData(totalRecords: $totalRecords, averageTemperature: $averageTemperature, averageHumidity: $averageHumidity, statusSummary: $statusSummary)';
}


}

/// @nodoc
abstract mixin class $StatsDataCopyWith<$Res>  {
  factory $StatsDataCopyWith(StatsData value, $Res Function(StatsData) _then) = _$StatsDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_records') int totalRecords,@JsonKey(name: 'average_temperature') double averageTemperature,@JsonKey(name: 'average_humidity') double averageHumidity,@JsonKey(name: 'status_summary') Map<String, int> statusSummary
});




}
/// @nodoc
class _$StatsDataCopyWithImpl<$Res>
    implements $StatsDataCopyWith<$Res> {
  _$StatsDataCopyWithImpl(this._self, this._then);

  final StatsData _self;
  final $Res Function(StatsData) _then;

/// Create a copy of StatsData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalRecords = null,Object? averageTemperature = null,Object? averageHumidity = null,Object? statusSummary = null,}) {
  return _then(_self.copyWith(
totalRecords: null == totalRecords ? _self.totalRecords : totalRecords // ignore: cast_nullable_to_non_nullable
as int,averageTemperature: null == averageTemperature ? _self.averageTemperature : averageTemperature // ignore: cast_nullable_to_non_nullable
as double,averageHumidity: null == averageHumidity ? _self.averageHumidity : averageHumidity // ignore: cast_nullable_to_non_nullable
as double,statusSummary: null == statusSummary ? _self.statusSummary : statusSummary // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsData].
extension StatsDataPatterns on StatsData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsData value)  $default,){
final _that = this;
switch (_that) {
case _StatsData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsData value)?  $default,){
final _that = this;
switch (_that) {
case _StatsData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_records')  int totalRecords, @JsonKey(name: 'average_temperature')  double averageTemperature, @JsonKey(name: 'average_humidity')  double averageHumidity, @JsonKey(name: 'status_summary')  Map<String, int> statusSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsData() when $default != null:
return $default(_that.totalRecords,_that.averageTemperature,_that.averageHumidity,_that.statusSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_records')  int totalRecords, @JsonKey(name: 'average_temperature')  double averageTemperature, @JsonKey(name: 'average_humidity')  double averageHumidity, @JsonKey(name: 'status_summary')  Map<String, int> statusSummary)  $default,) {final _that = this;
switch (_that) {
case _StatsData():
return $default(_that.totalRecords,_that.averageTemperature,_that.averageHumidity,_that.statusSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_records')  int totalRecords, @JsonKey(name: 'average_temperature')  double averageTemperature, @JsonKey(name: 'average_humidity')  double averageHumidity, @JsonKey(name: 'status_summary')  Map<String, int> statusSummary)?  $default,) {final _that = this;
switch (_that) {
case _StatsData() when $default != null:
return $default(_that.totalRecords,_that.averageTemperature,_that.averageHumidity,_that.statusSummary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatsData implements StatsData {
  const _StatsData({@JsonKey(name: 'total_records') required this.totalRecords, @JsonKey(name: 'average_temperature') required this.averageTemperature, @JsonKey(name: 'average_humidity') required this.averageHumidity, @JsonKey(name: 'status_summary') required final  Map<String, int> statusSummary}): _statusSummary = statusSummary;
  factory _StatsData.fromJson(Map<String, dynamic> json) => _$StatsDataFromJson(json);

@override@JsonKey(name: 'total_records') final  int totalRecords;
@override@JsonKey(name: 'average_temperature') final  double averageTemperature;
@override@JsonKey(name: 'average_humidity') final  double averageHumidity;
 final  Map<String, int> _statusSummary;
@override@JsonKey(name: 'status_summary') Map<String, int> get statusSummary {
  if (_statusSummary is EqualUnmodifiableMapView) return _statusSummary;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_statusSummary);
}


/// Create a copy of StatsData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsDataCopyWith<_StatsData> get copyWith => __$StatsDataCopyWithImpl<_StatsData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatsDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsData&&(identical(other.totalRecords, totalRecords) || other.totalRecords == totalRecords)&&(identical(other.averageTemperature, averageTemperature) || other.averageTemperature == averageTemperature)&&(identical(other.averageHumidity, averageHumidity) || other.averageHumidity == averageHumidity)&&const DeepCollectionEquality().equals(other._statusSummary, _statusSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRecords,averageTemperature,averageHumidity,const DeepCollectionEquality().hash(_statusSummary));

@override
String toString() {
  return 'StatsData(totalRecords: $totalRecords, averageTemperature: $averageTemperature, averageHumidity: $averageHumidity, statusSummary: $statusSummary)';
}


}

/// @nodoc
abstract mixin class _$StatsDataCopyWith<$Res> implements $StatsDataCopyWith<$Res> {
  factory _$StatsDataCopyWith(_StatsData value, $Res Function(_StatsData) _then) = __$StatsDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_records') int totalRecords,@JsonKey(name: 'average_temperature') double averageTemperature,@JsonKey(name: 'average_humidity') double averageHumidity,@JsonKey(name: 'status_summary') Map<String, int> statusSummary
});




}
/// @nodoc
class __$StatsDataCopyWithImpl<$Res>
    implements _$StatsDataCopyWith<$Res> {
  __$StatsDataCopyWithImpl(this._self, this._then);

  final _StatsData _self;
  final $Res Function(_StatsData) _then;

/// Create a copy of StatsData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalRecords = null,Object? averageTemperature = null,Object? averageHumidity = null,Object? statusSummary = null,}) {
  return _then(_StatsData(
totalRecords: null == totalRecords ? _self.totalRecords : totalRecords // ignore: cast_nullable_to_non_nullable
as int,averageTemperature: null == averageTemperature ? _self.averageTemperature : averageTemperature // ignore: cast_nullable_to_non_nullable
as double,averageHumidity: null == averageHumidity ? _self.averageHumidity : averageHumidity // ignore: cast_nullable_to_non_nullable
as double,statusSummary: null == statusSummary ? _self._statusSummary : statusSummary // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
