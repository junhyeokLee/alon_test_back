import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/sensor_data.dart';
import '../providers/sensor_provider.dart';

class SensorMenu extends ConsumerWidget {
  final SensorData sensor;
  const SensorMenu({super.key, required this.sensor});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_horiz_rounded, color: Colors.grey),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      onSelected: (mode) async {
        try {
          await ref.read(apiServiceProvider).updateSensorMode(sensor.serialNumber, mode);
          ref.invalidate(sensorDataProvider);
          ref.invalidate(statsProvider);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('모드가 ${mode == 'NORMAL' ? '일반' : '응급'}으로 변경되었습니다.'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('오류 발생: $e'),
                backgroundColor: Colors.redAccent,
              ),
            );
          }
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'NORMAL', child: Text('일반 모드로 변경')),
        const PopupMenuItem(value: 'EMERGENCY', child: Text('응급 모드로 변경')),
      ],
    );
  }
}
