import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/sensor_data.dart';
import 'sensor_menu.dart';

class SensorListCard extends StatelessWidget {
  final SensorData sensor;
  final int index;

  const SensorListCard({
    super.key,
    required this.sensor,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final isFailure = sensor.status == 'FAILURE';
    final isEmergency = sensor.mode == 'EMERGENCY';
    final primaryColor = isFailure ? Colors.redAccent : (isEmergency ? Colors.orangeAccent : Colors.tealAccent);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: primaryColor.withOpacity(0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(width: 8, color: primaryColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.sensors_rounded, color: primaryColor, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  sensor.serialNumber,
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  DateFormat('yyyy-MM-dd HH:mm:ss').format(sensor.timestamp.toLocal()),
                                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                          ModeIndicator(mode: sensor.mode),
                          const SizedBox(width: 8),
                          SensorMenu(sensor: sensor),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          MetricValue(
                            icon: Icons.thermostat_outlined,
                            label: '온도',
                            value: '${sensor.metrics.temperature.toStringAsFixed(1)}°',
                          ),
                          MetricValue(
                            icon: Icons.water_drop_outlined,
                            label: '습도',
                            value: '${sensor.metrics.humidity.toStringAsFixed(0)}%',
                          ),
                          MetricValue(
                            icon: Icons.air_outlined,
                            label: '공기질',
                            value: '${sensor.metrics.airQuality}',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: Colors.grey, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            '${sensor.location.lat.toStringAsFixed(4)}, ${sensor.location.lng.toStringAsFixed(4)}',
                            style: const TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                          const Spacer(),
                          Text(
                            isFailure ? '오류(FAILURE)' : '상태 양호',
                            style: GoogleFonts.outfit(
                              color: primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MetricValue extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const MetricValue({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(height: 6),
        Text(value, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
}

class ModeIndicator extends StatelessWidget {
  final String mode;
  const ModeIndicator({super.key, required this.mode});

  @override
  Widget build(BuildContext context) {
    final isEmergency = mode == 'EMERGENCY';
    final color = isEmergency ? Colors.orangeAccent : Colors.blueAccent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Text(
        isEmergency ? '응급' : '일반',
        style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }
}
