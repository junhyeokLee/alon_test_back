// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sensor_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocationData _$LocationDataFromJson(Map<String, dynamic> json) =>
    _LocationData(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );

Map<String, dynamic> _$LocationDataToJson(_LocationData instance) =>
    <String, dynamic>{'lat': instance.lat, 'lng': instance.lng};

_SensorMetrics _$SensorMetricsFromJson(Map<String, dynamic> json) =>
    _SensorMetrics(
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      pressure: (json['pressure'] as num).toDouble(),
      airQuality: (json['air_quality'] as num).toInt(),
    );

Map<String, dynamic> _$SensorMetricsToJson(_SensorMetrics instance) =>
    <String, dynamic>{
      'temperature': instance.temperature,
      'humidity': instance.humidity,
      'pressure': instance.pressure,
      'air_quality': instance.airQuality,
    };

_SensorData _$SensorDataFromJson(Map<String, dynamic> json) => _SensorData(
  id: (json['id'] as num).toInt(),
  serialNumber: json['serial_number'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  serverReceivedAt: DateTime.parse(json['server_received_at'] as String),
  mode: json['mode'] as String,
  metrics: SensorMetrics.fromJson(json['metrics'] as Map<String, dynamic>),
  location: LocationData.fromJson(json['location'] as Map<String, dynamic>),
  status: json['status'] as String,
);

Map<String, dynamic> _$SensorDataToJson(_SensorData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'serial_number': instance.serialNumber,
      'timestamp': instance.timestamp.toIso8601String(),
      'server_received_at': instance.serverReceivedAt.toIso8601String(),
      'mode': instance.mode,
      'metrics': instance.metrics,
      'location': instance.location,
      'status': instance.status,
    };

_PaginationData _$PaginationDataFromJson(Map<String, dynamic> json) =>
    _PaginationData(
      totalCount: (json['total_count'] as num).toInt(),
      currentPage: (json['current_page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalPages: (json['total_pages'] as num).toInt(),
      hasNextPage: json['has_next_page'] as bool,
      hasPrevPage: json['has_prev_page'] as bool,
    );

Map<String, dynamic> _$PaginationDataToJson(_PaginationData instance) =>
    <String, dynamic>{
      'total_count': instance.totalCount,
      'current_page': instance.currentPage,
      'limit': instance.limit,
      'total_pages': instance.totalPages,
      'has_next_page': instance.hasNextPage,
      'has_prev_page': instance.hasPrevPage,
    };

_PaginatedSensorResponse _$PaginatedSensorResponseFromJson(
  Map<String, dynamic> json,
) => _PaginatedSensorResponse(
  success: json['success'] as bool,
  data: (json['data'] as List<dynamic>)
      .map((e) => SensorData.fromJson(e as Map<String, dynamic>))
      .toList(),
  pagination: PaginationData.fromJson(
    json['pagination'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PaginatedSensorResponseToJson(
  _PaginatedSensorResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'pagination': instance.pagination,
};

_SensorStatus _$SensorStatusFromJson(Map<String, dynamic> json) =>
    _SensorStatus(
      serialNumber: json['serial_number'] as String,
      lastReceivedAt: DateTime.parse(json['last_received_at'] as String),
      mode: json['mode'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$SensorStatusToJson(_SensorStatus instance) =>
    <String, dynamic>{
      'serial_number': instance.serialNumber,
      'last_received_at': instance.lastReceivedAt.toIso8601String(),
      'mode': instance.mode,
      'status': instance.status,
    };

_StatsData _$StatsDataFromJson(Map<String, dynamic> json) => _StatsData(
  totalRecords: (json['total_records'] as num).toInt(),
  averageTemperature: (json['average_temperature'] as num).toDouble(),
  averageHumidity: (json['average_humidity'] as num).toDouble(),
  statusSummary: Map<String, int>.from(json['status_summary'] as Map),
);

Map<String, dynamic> _$StatsDataToJson(_StatsData instance) =>
    <String, dynamic>{
      'total_records': instance.totalRecords,
      'average_temperature': instance.averageTemperature,
      'average_humidity': instance.averageHumidity,
      'status_summary': instance.statusSummary,
    };
