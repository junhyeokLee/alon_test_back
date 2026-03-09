import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/sensor_data.dart';

class ApiService {
  final Dio _dio;

  ApiService() : _dio = Dio(BaseOptions(
    baseUrl: 'http://localhost:8000/api/v1/sensors',
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 3),
  )) {
    // Add logging interceptor for better operational visibility
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        if (kDebugMode) print('API Request: ${options.method} ${options.path}');
        return handler.next(options);
      },
      onError: (DioException e, handler) {
        if (kDebugMode) print('API Error: ${e.response?.statusCode} - ${e.message}');
        return handler.next(e);
      },
    ));
  }

  Future<PaginatedSensorResponse> fetchSensorData({
    String? serialNumber,
    String? mode,
    DateTime? startTime,
    DateTime? endTime,
    int skip = 0,
    int limit = 20,
  }) async {
    try {
      final Map<String, dynamic> queryParams = {
        'skip': skip,
        'limit': limit,
      };
      if (serialNumber != null && serialNumber.isNotEmpty) queryParams['serial_number'] = serialNumber;
      if (mode != null && mode.isNotEmpty) queryParams['mode'] = mode;
      
      // Timezone normalization: Convert local time to ISO8601 for server (which assumes UTC if parity is maintained)
      if (startTime != null) queryParams['start_time'] = startTime.toUtc().toIso8601String();
      if (endTime != null) queryParams['end_time'] = endTime.toUtc().toIso8601String();

      final response = await _dio.get('/data', queryParameters: queryParams);
      return PaginatedSensorResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      throw Exception('시스템 오류가 발생했습니다: $e');
    }
  }

  Future<StatsData> fetchStats() async {
    try {
      final response = await _dio.get('/stats');
      return StatsData.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Future<void> updateSensorMode(String serialNumber, String mode) async {
    try {
      await _dio.patch('/status/$serialNumber', queryParameters: {'mode': mode});
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  String _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) return '서버 연결 시간이 초과되었습니다.';
    if (e.response?.statusCode == 422) return '데이터 유효성 검증에 실패했습니다. (파라미터 오류)';
    if (e.response?.statusCode == 404) return '요청한 리소스를 찾을 수 없습니다.';
    return '데이터를 불러오는 중 오류가 발생했습니다: ${e.message}';
  }
}
