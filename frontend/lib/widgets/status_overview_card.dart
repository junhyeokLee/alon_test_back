import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/sensor_data.dart';

class StatusOverviewCard extends StatelessWidget {
  final StatsData stats;
  const StatusOverviewCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final healthy = (stats.statusSummary['HEALTHY'] ?? 0).toDouble();
    final failure = (stats.statusSummary['FAILURE'] ?? 0).toDouble();

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6750A4), Color(0xFF9182C4)],
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6750A4).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '시스템 상태 요약',
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 13,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  failure > 0 ? '경보 알림이 감지되었습니다' : '시스템이 안정적입니다',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                StatusIndicatorMini(label: '정상 센서', count: healthy.toInt(), color: Colors.greenAccent),
                StatusIndicatorMini(label: '장애 센서', count: failure.toInt(), color: Colors.redAccent),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 120,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 5,
                  centerSpaceRadius: 30,
                  sections: [
                    PieChartSectionData(
                      color: Colors.greenAccent,
                      value: healthy == 0 && failure == 0 ? 1 : healthy,
                      radius: 10,
                      title: '',
                      showTitle: false,
                    ),
                    PieChartSectionData(
                      color: Colors.redAccent,
                      value: failure,
                      radius: 10,
                      title: '',
                      showTitle: false,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StatusIndicatorMini extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const StatusIndicatorMini({
    super.key,
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 10),
          Text('$label:', style: const TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(width: 6),
          Text(
            '$count',
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
