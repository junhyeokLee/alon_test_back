import 'package:freezed_annotation/freezed_annotation.dart';

part 'sensor_data.freezed.dart';
part 'sensor_data.g.dart';

@freezed
abstract class LocationData with _$LocationData {
  const factory LocationData({
    required double lat,
    required double lng,
  }) = _LocationData;

  factory LocationData.fromJson(Map<String, dynamic> json) => _$LocationDataFromJson(json);
}

@freezed
abstract class SensorMetrics with _$SensorMetrics {
  const factory SensorMetrics({
    required double temperature,
    required double humidity,
    required double pressure,
    @JsonKey(name: 'air_quality') required int airQuality,
  }) = _SensorMetrics;

  factory SensorMetrics.fromJson(Map<String, dynamic> json) => _$SensorMetricsFromJson(json);
}

@freezed
abstract class SensorData with _$SensorData {
  const factory SensorData({
    required int id,
    @JsonKey(name: 'serial_number') required String serialNumber,
    required DateTime timestamp,
    @JsonKey(name: 'server_received_at') required DateTime serverReceivedAt,
    required String mode,
    required SensorMetrics metrics,
    required LocationData location,
    required String status,
  }) = _SensorData;

  factory SensorData.fromJson(Map<String, dynamic> json) => _$SensorDataFromJson(json);
}

@freezed
abstract class PaginationData with _$PaginationData {
  const factory PaginationData({
    @JsonKey(name: 'total_count') required int totalCount,
    @JsonKey(name: 'current_page') required int currentPage,
    required int limit,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'has_next_page') required bool hasNextPage,
    @JsonKey(name: 'has_prev_page') required bool hasPrevPage,
  }) = _PaginationData;

  factory PaginationData.fromJson(Map<String, dynamic> json) => _$PaginationDataFromJson(json);
}

@freezed
abstract class PaginatedSensorResponse with _$PaginatedSensorResponse {
  const factory PaginatedSensorResponse({
    required bool success,
    required List<SensorData> data,
    required PaginationData pagination,
  }) = _PaginatedSensorResponse;

  factory PaginatedSensorResponse.fromJson(Map<String, dynamic> json) => _$PaginatedSensorResponseFromJson(json);
}

@freezed
abstract class SensorStatus with _$SensorStatus {
  const factory SensorStatus({
    @JsonKey(name: 'serial_number') required String serialNumber,
    @JsonKey(name: 'last_received_at') required DateTime lastReceivedAt,
    required String mode,
    required String status,
  }) = _SensorStatus;

  factory SensorStatus.fromJson(Map<String, dynamic> json) => _$SensorStatusFromJson(json);
}

@freezed
abstract class StatsData with _$StatsData {
  const factory StatsData({
    @JsonKey(name: 'total_records') required int totalRecords,
    @JsonKey(name: 'average_temperature') required double averageTemperature,
    @JsonKey(name: 'average_humidity') required double averageHumidity,
    @JsonKey(name: 'status_summary') required Map<String, int> statusSummary,
  }) = _StatsData;

  factory StatsData.fromJson(Map<String, dynamic> json) => _$StatsDataFromJson(json);
}
