import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/sensor_data.dart';
import '../services/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

// Filters State
class FilterState {
  final String? serialNumber;
  final String? mode;
  final DateTime? startTime;
  final DateTime? endTime;

  FilterState({this.serialNumber, this.mode, this.startTime, this.endTime});

  FilterState copyWith({
    String? serialNumber,
    String? mode,
    DateTime? startTime,
    DateTime? endTime,
    bool clearSerial = false,
    bool clearMode = false,
    bool clearTime = false,
  }) {
    return FilterState(
      serialNumber: clearSerial ? null : (serialNumber ?? this.serialNumber),
      mode: clearMode ? null : (mode ?? this.mode),
      startTime: clearTime ? null : (startTime ?? this.startTime),
      endTime: clearTime ? null : (endTime ?? this.endTime),
    );
  }
}

class FilterNotifier extends Notifier<FilterState> {
  @override
  FilterState build() => FilterState();

  void updateState(FilterState newState) {
    state = newState;
  }
}

final filterProvider = NotifierProvider<FilterNotifier, FilterState>(FilterNotifier.new);

// Data Provider
final sensorDataProvider = FutureProvider<PaginatedSensorResponse>((ref) async {
  final api = ref.watch(apiServiceProvider);
  final filters = ref.watch(filterProvider);
  
  // Auto-refresh logic (every 5 seconds)
  final link = ref.keepAlive();
  final timer = Timer.periodic(const Duration(seconds: 5), (_) {
    ref.invalidateSelf();
  });
  ref.onDispose(() => timer.cancel());

  return await api.fetchSensorData(
    serialNumber: filters.serialNumber,
    mode: filters.mode,
    startTime: filters.startTime,
    endTime: filters.endTime,
  );
});

// Stats Provider
final statsProvider = FutureProvider<StatsData>((ref) async {
  final api = ref.watch(apiServiceProvider);
  
  // Auto-refresh logic (every 5 seconds)
  final link = ref.keepAlive();
  final timer = Timer.periodic(const Duration(seconds: 5), (_) {
    ref.invalidateSelf();
  });
  ref.onDispose(() => timer.cancel());

  return await api.fetchStats();
});
